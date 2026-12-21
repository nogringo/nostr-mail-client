import 'dart:convert';

import 'package:broadcast_queue_shim_for_ndk/broadcast_queue_shim_for_ndk.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:ndk/entities.dart';
import 'package:ndk/ndk.dart';
import 'package:ndk/shared/nips/nip01/bip340.dart';
import 'package:ndk/shared/nips/nip01/key_pair.dart';
import 'package:sembast/sembast_memory.dart';

import 'package:nmail_core/models/scheduler_dvm.dart';
import 'package:nmail_core/services/nostr_mail_service.dart';
import 'package:nmail_core/services/storage_service.dart';

import '../helpers/test_relay.dart';

Future<Nip01Event> _sign(
  KeyPair author, {
  required int kind,
  required List<List<String>> tags,
  String content = '',
  int createdAt = 0,
}) =>
    Bip340EventSigner(
      privateKey: author.privateKey,
      publicKey: author.publicKey,
    ).sign(
      Nip01Event(
        pubKey: author.publicKey,
        kind: kind,
        tags: tags,
        content: content,
        createdAt: createdAt,
      ),
    );

void main() {
  late TestRelay outbox;
  late TestRelay dvmRelay;
  late KeyPair user;
  late KeyPair dvmKey;
  late Ndk ndk;
  late NostrMailService service;
  final openNdks = <Ndk>[];

  Ndk newNdk() {
    final ndk = Ndk(
      NdkConfig(
        cache: MemCacheManager(),
        eventVerifier: Bip340EventVerifier(useIsolate: false),
        bootstrapRelays: const [],
        logLevel: LogLevel.off,
      ),
    );
    openNdks.add(ndk);
    return ndk;
  }

  /// Logs the user in on a device that has nothing in its cache but their
  /// relay list.
  Future<void> startDevice() async {
    await GetIt.I.reset();
    ndk = newNdk();
    ndk.accounts.loginPrivateKey(
      pubkey: user.publicKey,
      privkey: user.privateKey!,
    );
    await ndk.config.cache.saveEvent(
      await _sign(
        user,
        kind: Nip65.kKind,
        tags: [
          ['r', outbox.url],
        ],
      ),
    );
    final db = await newDatabaseFactoryMemory().openDatabase('app');
    GetIt.I.registerSingleton<Ndk>(ndk);
    GetIt.I.registerSingleton(StorageService()..db = db);
    GetIt.I.registerSingleton(
      OfflineBroadcast(
        db: db,
        relayListFn: (_, _, _) async => UrlListLookup.found([outbox.url]),
        broadcastFn: (event, relays) =>
            ndk.broadcast.broadcast(nostrEvent: event, specificRelays: relays),
      ),
      dispose: (queue) => queue.dispose(),
    );
    service = NostrMailService();
  }

  void hold(TestRelay relay, Nip01Event event) =>
      relay.events.add(Nip01EventModel.fromEntity(event).toJson());

  Future<List<Map<String, dynamic>>> publishedLists() async {
    final queue = GetIt.I<OfflineBroadcast>();
    await queue.retryNow();
    await queue.watchPending().firstWhere((pending) => pending.isEmpty);
    return outbox.ofKind(genericListKind).toList();
  }

  setUp(() async {
    outbox = await TestRelay.start();
    dvmRelay = await TestRelay.start();
    user = Bip340.generatePrivateKey();
    dvmKey = Bip340.generatePrivateKey();
    hold(
      dvmRelay,
      await _sign(
        dvmKey,
        kind: Nip65.kKind,
        tags: [
          ['r', 'wss://jobs.example.com'],
        ],
      ),
    );
    await startDevice();
  });

  tearDown(() async {
    await GetIt.I.reset();
    for (final ndk in openNdks) {
      await ndk.destroy();
    }
    openNdks.clear();
    await outbox.stop();
    await dvmRelay.stop();
  });

  SchedulerDvm dvm() =>
      SchedulerDvm(pubkey: dvmKey.publicKey, relays: [dvmRelay.url]);

  test(
    'publishes the DVMs encrypted, and reads them on another device',
    () async {
      expect(await service.getSchedulerDvms(), isEmpty);
      await service.updateSchedulerDvms((dvms) => [...dvms, dvm()]);

      final event = (await publishedLists()).single;
      expect(event['tags'], [
        ['d', 'scheduler-dvms'],
      ]);
      expect(event['content'], isNot(contains(dvmKey.publicKey)));
      final plaintext = await ndk.accounts
          .getLoggedAccount()!
          .signer
          .decryptNip44(
            ciphertext: event['content'],
            senderPubKey: user.publicKey,
          );
      expect(jsonDecode(plaintext!), [
        ['p', dvmKey.publicKey, dvmRelay.url],
      ]);

      await startDevice();
      expect(await service.getCachedSchedulerDvms(), isEmpty);
      final read = (await service.getSchedulerDvms()).single;
      expect(read.pubkey, dvmKey.publicKey);
      expect(read.relays, [dvmRelay.url]);
      expect(
        (await service.getCachedSchedulerDvms()).single.pubkey,
        dvmKey.publicKey,
      );
    },
  );

  test('edits what another client published last', () async {
    await service.updateSchedulerDvms((_) => [dvm()]);
    await publishedLists();

    final other = Bip340.generatePrivateKey().publicKey;
    final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    hold(
      outbox,
      await _sign(
        user,
        kind: genericListKind,
        createdAt: now + 5,
        tags: [
          ['d', schedulerDvmsListName],
        ],
        content: (await ndk.accounts.getLoggedAccount()!.signer.encryptNip44(
          plaintext: jsonEncode([
            ['p', other, dvmRelay.url],
          ]),
          recipientPubKey: user.publicKey,
        ))!,
      ),
    );

    final saved = await service.updateSchedulerDvms((dvms) => [...dvms, dvm()]);
    expect([for (final dvm in saved) dvm.pubkey], [other, dvmKey.publicKey]);
    expect((await publishedLists()).last['created_at'], now + 6);
  });

  test('leaves the other generic lists alone', () async {
    hold(
      outbox,
      await _sign(
        user,
        kind: genericListKind,
        tags: [
          ['d', 'trusted-domains'],
          ['p', dvmKey.publicKey],
        ],
      ),
    );
    expect(await service.getSchedulerDvms(), isEmpty);
  });

  test('refuses an edit when the list cannot be known', () async {
    await outbox.stop();
    await expectLater(
      service.updateSchedulerDvms((dvms) => [...dvms, dvm()]),
      throwsStateError,
    );
  });

  test('refuses to overwrite a list it cannot decrypt', () async {
    hold(
      outbox,
      await _sign(
        user,
        kind: genericListKind,
        tags: [
          ['d', schedulerDvmsListName],
        ],
        content: 'not a ciphertext',
      ),
    );
    await expectLater(
      service.updateSchedulerDvms((dvms) => [...dvms, dvm()]),
      throwsA(anything),
    );
    expect(await publishedLists(), hasLength(1));
  });

  test('finds the relay list of a DVM only its own relay serves', () async {
    await service.locateSchedulerDvms([dvm()]);
    final relayList = await ndk.config.cache.loadUserRelayList(
      dvmKey.publicKey,
    );
    expect(relayList?.readUrls, ['wss://jobs.example.com']);
  });

  test('keeps the relay of an nprofile that serves the relay list', () async {
    final located = await service.locateSchedulerDvms([
      SchedulerDvm(
        pubkey: dvmKey.publicKey,
        relays: [outbox.url, dvmRelay.url],
      ),
    ]);
    expect(located.single.relays, [dvmRelay.url]);
  });
}
