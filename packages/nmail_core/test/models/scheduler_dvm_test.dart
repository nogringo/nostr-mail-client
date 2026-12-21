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
    expect(dvm.reference, npub);
  });

  test('reads the pubkey and the relays of an nprofile', () {
    final nprofile = Nip19.encodeNprofile(
      pubkey: pubkey,
      relays: ['wss://dvm.example.com', 'ws://192.168.1.10:7777'],
    );
    final dvm = SchedulerDvm.tryParse(nprofile)!;
    expect(dvm.pubkey, pubkey);
    expect(dvm.relays, ['wss://dvm.example.com', 'ws://192.168.1.10:7777']);
    expect(dvm.reference, nprofile);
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
    expect(SchedulerDvm.tryParse('  nostr:$npub ')!.reference, npub);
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
}
