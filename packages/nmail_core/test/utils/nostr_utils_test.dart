import 'package:flutter_test/flutter_test.dart';
import 'package:ndk/ndk.dart';
import 'package:nmail_core/utils/nostr_utils.dart';

void main() {
  group('lowercaseNip19Key', () {
    final npub = Nip19.encodePubKey('a' * 64);

    test('lowercases an uppercase or capitalized key', () {
      expect(lowercaseNip19Key(npub.toUpperCase()), npub);
      expect(lowercaseNip19Key('N${npub.substring(1)}'), npub);
    });

    test('leaves other input as typed', () {
      expect(lowercaseNip19Key('Alice@Example.com'), 'Alice@Example.com');
    });
  });

  group('shortNpub', () {
    test('keeps the start and the end of the npub', () {
      // NIP-19 example key.
      const pubkey =
          '3bf0c63fcb93463407af97a5e5ee64fa883d107ef9e558472c4eb9aaaefa459d';

      expect(shortNpub(pubkey), 'npub180cvv07...yjh6w6');
    });
  });

  group('nostrEventReferenceFromString', () {
    const eventId =
        '0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef';

    test('accepts hex event ids', () {
      final reference = nostrEventReferenceFromString(eventId.toUpperCase());

      expect(reference?.eventId, eventId);
      expect(reference?.relays, isEmpty);
    });

    test('accepts note ids', () {
      final note = Nip19.encodeNoteId(eventId);

      final reference = nostrEventReferenceFromString(note);

      expect(reference?.eventId, eventId);
      expect(reference?.relays, isEmpty);
    });

    test('preserves nevent relay hints', () {
      final nevent = Nip19.encodeNevent(
        eventId: eventId,
        relays: const ['wss://relay.example', 'wss://relay2.example'],
        kind: 1059,
      );

      final reference = nostrEventReferenceFromString(nevent);

      expect(reference?.eventId, eventId);
      expect(reference?.relays, const [
        'wss://relay.example',
        'wss://relay2.example',
      ]);
    });

    test('rejects invalid references', () {
      expect(nostrEventReferenceFromString('not-an-event'), isNull);
    });
  });
}
