import 'package:ndk/ndk.dart';

import 'package:nmail_core/config/nostr_config.dart';
import 'package:nmail_core/utils/nostr_utils.dart';
import 'package:nmail_core/utils/relay_utils.dart';

/// A DVM sending the scheduled emails of the user.
class SchedulerDvm {
  const SchedulerDvm({
    required this.reference,
    required this.pubkey,
    this.relays = const [],
  });

  /// The npub or nprofile it was read from.
  final String reference;
  final String pubkey;

  /// Relays of the nprofile, for a DVM not announced on public relays.
  final List<String> relays;

  static final byDefault = SchedulerDvm(
    reference: Nip19.encodePubKey(NostrConfig.schedulerDvm),
    pubkey: NostrConfig.schedulerDvm,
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
      return SchedulerDvm(reference: reference, pubkey: pubkey);
    }

    if (reference.startsWith('nprofile1')) {
      try {
        final nprofile = Nip19.decodeNprofile(reference);
        return SchedulerDvm(
          reference: reference,
          pubkey: nprofile.pubkey,
          relays: [
            ...?nprofile.relays,
          ].map(normalizeRelayUrl).where(isValidRelayUrl).toList(),
        );
      } catch (_) {
        return null;
      }
    }

    return null;
  }
}
