import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:ndk/ndk.dart';

import 'package:nmail_core/models/ndk_data_response.dart';
import 'package:nmail_core/services/device_connectivity_service.dart';
import 'package:nmail_core/services/metadata_reader.dart';
import 'package:nmail_core/services/relay_list_discovery.dart';
import 'package:nmail_core/utils/profile_notifier.dart';

/// Reactive, in-RAM cache of Nostr profile metadata (kind 0).
///
/// NDK resolves metadata asynchronously - even a cache hit goes through the
/// async Sembast cache - so avatars and names "flash" from a placeholder to
/// the real value on every widget build. This service keeps one
/// [ProfileNotifier] per pubkey for the whole app lifetime: the first lookup
/// returns null and kicks off a one-shot load, every later lookup is
/// synchronous, so the value never flashes again once resolved.
///
/// Listen to [of] to rebuild when the metadata arrives.
class MetadataService {
  final Ndk _ndk = GetIt.I<Ndk>();

  late final RelayListDiscovery _discovery = RelayListDiscovery(
    _ndk,
    device: GetIt.I<DeviceConnectivityService>(),
  );
  late final MetadataReader _reader = MetadataReader(_ndk, _discovery);

  /// One reactive slot per pubkey, kept for the app's lifetime.
  final Map<String, ProfileNotifier> _cache = {};

  final _resolved = StreamController<Metadata>.broadcast();

  /// Each profile [of] resolves, as it arrives: from the cache, then relays.
  Stream<Metadata> get resolved => _resolved.stream;

  /// Reactive accessor. Returns immediately with whatever is known (possibly
  /// null) and triggers a background load on the first miss. Listen to it to
  /// rebuild once the metadata is resolved. [hintRelays] only serve that first
  /// load, see [MetadataReader.read].
  ValueListenable<Metadata?> of(
    String pubkey, {
    List<String> hintRelays = const [],
  }) {
    final existing = _cache[pubkey];
    if (existing != null) return existing;

    final slot = ProfileNotifier();
    _cache[pubkey] = slot;
    _load(pubkey, hintRelays);
    return slot;
  }

  /// Puts [metadata] on screen wherever its profile is shown.
  ///
  /// Only a newer copy replaces the shown one: every read builds a new object,
  /// and notifying for the same profile would loop a listener that reads again.
  void show(Metadata metadata) {
    final slot = _cache[metadata.pubKey];
    if (slot == null) return;
    final shown = slot.value?.updatedAt;
    final updatedAt = metadata.updatedAt;
    if (shown != null && updatedAt != null && updatedAt <= shown) return;
    slot.value = metadata;
  }

  /// Drops the slot for [pubkey] and blanks it first, so widgets still holding
  /// the old reference stop showing a profile the app has just erased.
  void forget(String pubkey) {
    _cache.remove(pubkey)?.value = null;
  }

  /// The underlying local-first read, for callers that need to tell "not known
  /// yet" from "no profile exists".
  NdkDataResponse<Metadata> read(String pubkey, {Duration? timeout}) =>
      _reader.read(pubkey, timeout: timeout);

  /// Resolves through the author's write relays, and returns null rather than
  /// throwing when no relay could confirm the absence.
  Future<Metadata?> load(String pubkey, {Duration? timeout}) async {
    try {
      return await _reader.load(pubkey, timeout: timeout);
    } catch (_) {
      return null;
    }
  }

  /// Many profiles at once, each resolved through its author's write relays.
  /// Authors whose profile could not be found are absent from the map.
  Future<Map<String, Metadata>> loadMany(
    List<String> pubkeys, {
    Duration? timeout,
  }) async {
    try {
      final loaded = await _reader.loadMany(pubkeys, timeout: timeout);
      for (final entry in loaded.entries) {
        show(entry.value);
      }
      return loaded;
    } catch (_) {
      return const {};
    }
  }

  /// See [MetadataReader.writeRelays].
  Future<List<String>> writeRelaysOf(String pubkey) =>
      _reader.writeRelays(pubkey);

  void dispose() {
    _resolved.close();
    _discovery.dispose();
  }

  Future<void> _load(String pubkey, List<String> hintRelays) async {
    try {
      await for (final value
          in _reader.read(pubkey, hintRelays: hintRelays).stream) {
        final metadata = value.value;
        if (metadata != null) {
          show(metadata);
          _resolved.add(metadata);
        }
      }
    } catch (_) {
      // Absence could not be concluded: keep showing whatever is known.
    }
  }
}
