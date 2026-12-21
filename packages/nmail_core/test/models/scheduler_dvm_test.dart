import 'package:flutter_test/flutter_test.dart';
import 'package:ndk/ndk.dart';
import 'package:nmail_core/config/nostr_config.dart';
import 'package:nmail_core/models/scheduler_dvm.dart';

void main() {
  const pubkey = NostrConfig.schedulerDvm;
  final npub = Nip19.encodePubKey(pubkey);

  test('reads an npub, which names no relay', () {
    final dvm = SchedulerDvm.tryParse(npub)!;
    expect(dvm.pubkey, pubkey);
    expect(dvm.relays, isEmpty);
  });

  test('reads the pubkey and the relays of an nprofile', () {
    final nprofile = Nip19.encodeNprofile(
      pubkey: pubkey,
      relays: ['wss://dvm.example.com', 'ws://192.168.1.10:7777'],
    );
    final dvm = SchedulerDvm.tryParse(nprofile)!;
    expect(dvm.pubkey, pubkey);
    expect(dvm.relays, ['wss://dvm.example.com', 'ws://192.168.1.10:7777']);
  });

  test('drops what is not a relay url from an nprofile', () {
    final dvm = SchedulerDvm.tryParse(
      Nip19.encodeNprofile(
        pubkey: pubkey,
        relays: ['https://example.com', 'wss://dvm.example.com'],
      ),
    )!;
    expect(dvm.relays, ['wss://dvm.example.com']);
  });

  test('accepts a nostr: link, surrounding spaces and uppercase', () {
    expect(SchedulerDvm.tryParse('  nostr:$npub ')!.pubkey, pubkey);
    expect(SchedulerDvm.tryParse(npub.toUpperCase())!.pubkey, pubkey);
  });

  test('refuses anything else', () {
    for (final input in [
      '',
      pubkey,
      'npub1',
      npub.substring(0, 40),
      '${npub.substring(0, npub.length - 1)}b',
      'nprofile1qqs',
      'alice@example.com',
      'wss://dvm.example.com',
      Nip19.encodePrivateKey(pubkey),
    ]) {
      expect(SchedulerDvm.tryParse(input), isNull, reason: input);
    }
  });

  test('writes one relay per DVM, as its list entry holds', () {
    expect(const SchedulerDvm(pubkey: pubkey).toTag(), ['p', pubkey]);
    expect(
      const SchedulerDvm(
        pubkey: pubkey,
        relays: ['wss://one.example.com', 'wss://two.example.com'],
      ).toTag(),
      ['p', pubkey, 'wss://one.example.com'],
    );
  });

  test('reads the DVMs of a list, each once', () {
    final other = 'a' * 64;
    final dvms = SchedulerDvm.listFromTags([
      ['d', 'scheduler-dvms'],
      ['p', pubkey, 'wss://one.example.com', 'ignored'],
      ['p', other.toUpperCase(), 'https://example.com'],
      ['p', pubkey, 'wss://two.example.com'],
      ['p', 'not a pubkey'],
      ['p'],
      [],
    ]);
    expect(
      [for (final dvm in dvms) dvm.toTag()],
      [
        ['p', pubkey, 'wss://one.example.com'],
        ['p', other],
      ],
    );
  });
}
