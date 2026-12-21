import 'package:ndk/ndk.dart';

import 'package:nmail_core/config/nostr_config.dart';
import 'package:nmail_core/utils/nostr_utils.dart';
import 'package:nmail_core/utils/relay_utils.dart';

/// A DVM sending the scheduled emails of the user.
class SchedulerDvm {
  const SchedulerDvm({required this.pubkey, this.relays = const []});

  final String pubkey;

  /// Where its relay list (kind 10002) is served. An nprofile may name
  /// several, its entry in the list of the user keeps the first.
  final List<String> relays;

  static const byDefault = SchedulerDvm(
    pubkey: NostrConfig.schedulerDvm,
    relays: [NostrConfig.schedulerDvmRelay],
  );

  bool get isDefault => pubkey == NostrConfig.schedulerDvm;

  /// Null when [input] is neither an npub nor an nprofile.
  static SchedulerDvm? tryParse(String input) {
    final reference = lowercaseNip19Key(
      input.trim().replaceFirst(RegExp('^nostr:'), ''),
    );

    if (reference.startsWith('npub1')) {
      final pubkey = Nip19.decode(reference);
      if (pubkey.length != 64) return null;
      return SchedulerDvm(pubkey: pubkey);
    }

    if (reference.startsWith('nprofile1')) {
      try {
        final nprofile = Nip19.decodeNprofile(reference);
        return SchedulerDvm(
          pubkey: nprofile.pubkey,
          relays: _validRelays([...?nprofile.relays]),
        );
      } catch (_) {
        return null;
      }
    }

    return null;
  }

  /// The DVMs of the `scheduler-dvms` list holding [tags].
  static List<SchedulerDvm> listFromTags(List<List<String>> tags) {
    final byPubkey = <String, SchedulerDvm>{};
    for (final tag in tags) {
      if (tag.length < 2 || tag[0] != 'p') continue;
      final pubkey = tag[1].toLowerCase();
      if (!RegExp(r'^[a-f0-9]{64}$').hasMatch(pubkey)) continue;
      byPubkey.putIfAbsent(
        pubkey,
        () => SchedulerDvm(
          pubkey: pubkey,
          relays: _validRelays(tag.skip(2).take(1)),
        ),
      );
    }
    return byPubkey.values.toList();
  }

  List<String> toTag() => ['p', pubkey, ...relays.take(1)];

  static List<String> _validRelays(Iterable<String> relays) =>
      relays.map(normalizeRelayUrl).where(isValidRelayUrl).toList();
}
