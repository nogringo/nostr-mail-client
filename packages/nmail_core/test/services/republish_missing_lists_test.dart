import 'package:broadcast_queue_shim_for_ndk/broadcast_queue_shim_for_ndk.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:ndk/entities.dart';
import 'package:ndk/ndk.dart';
import 'package:ndk/shared/nips/nip01/bip340.dart';
import 'package:ndk_drift/ndk_drift.dart';
import 'package:sembast/sembast_memory.dart';

import 'package:nmail_core/services/nostr_mail_service.dart';
import 'package:nmail_core/services/storage_service.dart';

import '../helpers/test_relay.dart';

void main() {
  late TestRelay outbox;
  late TestRelay indexer;
  late Ndk ndk;
  late String pubkey;
  late OfflineBroadcast queue;
  late NostrMailService service;

  Future<Nip01Event> cache(
    int kind,
    List<List<String>> tags, {
    int createdAt = 1000,
  }) async {
    final event = await ndk.accounts.getLoggedAccount()!.signer.sign(
      Nip01Event(
        pubKey: pubkey,
        kind: kind,
        tags: tags,
        content: '',
        createdAt: createdAt,
      ),
    );
    await ndk.config.cache.saveEvent(event);
    return event;
  }

  Future<void> cacheRelayList() => cache(Nip65.kKind, [
    ['r', outbox.url],
  ]);

  void hold(Nip01Event event) =>
      outbox.events.add(Nip01EventModel.fromEntity(event).toJson());

  Future<void> settle() => queue
      .watchPending()
      .firstWhere((pending) => pending.isEmpty)
      .timeout(const Duration(seconds: 10));

  setUp(() async {
    outbox = await TestRelay.start();
    indexer = await TestRelay.start();
    final database = NdkCacheDatabase.forTesting(NativeDatabase.memory());
    ndk = Ndk(
      NdkConfig(
        cache: DriftCacheManager(database),
        eventVerifier: Bip340EventVerifier(useIsolate: false),
        bootstrapRelays: const [],
        logLevel: LogLevel.off,
      ),
    );
    final keys = Bip340.generatePrivateKey();
    pubkey = keys.publicKey;
    ndk.accounts.loginPrivateKey(pubkey: pubkey, privkey: keys.privateKey!);

    final db = await newDatabaseFactoryMemory().openDatabase('app');
    queue = OfflineBroadcast.withNdk(
      ndk,
      db: db,
      relayListDiscoveryRelays: [indexer.url],
    );
    GetIt.I.registerSingleton(ndk);
    GetIt.I.registerSingleton(StorageService()..db = db);
    GetIt.I.registerSingleton(queue, dispose: (queue) => queue.dispose());
    service = NostrMailService();

    addTearDown(() async {
      await GetIt.I.reset();
      await ndk.destroy();
      await database.close();
      await outbox.stop();
      await indexer.stop();
    });
  });

  test('publishes the lists the registration lost, as signed', () async {
    final lists = [
      await cache(dmRelayListKind, [
        ['relay', 'wss://dm.example.com'],
      ]),
      await cache(blossomServerListKind, [
        ['server', 'https://blossom.example.com'],
      ]),
      await cache(privateRelayListKind, []),
    ];
    // What the registration of 0.22.0 did, without its relay list in the cache.
    for (final list in lists) {
      await queue.broadcast(
        list,
        relaySet: UrlSet.outbox(pubkey),
        pubkey: pubkey,
      );
    }
    await settle();
    expect(outbox.events, isEmpty);
    final lost = await queue.get(lists.first.id, pubkey: pubkey);
    expect(lost!.status, BroadcastStatus.failed);

    await cacheRelayList();
    await service.republishMissingLists();
    await settle();

    expect(
      {for (final event in outbox.events) event['id']},
      {for (final list in lists) list.id},
    );
  });

  test('leaves alone the lists a relay already holds', () async {
    await cacheRelayList();
    hold(await cache(dmRelayListKind, []));
    final missing = await cache(blossomServerListKind, []);

    await service.republishMissingLists();
    await settle();

    expect((await queue.listAll()).map((record) => record.id), [missing.id]);
  });

  test('keeps the newer list another device published', () async {
    await cacheRelayList();
    final newer = await cache(dmRelayListKind, [
      ['relay', 'wss://newer.example.com'],
    ], createdAt: 2000);
    hold(newer);
    await ndk.config.cache.removeEvent(newer.id);
    await cache(dmRelayListKind, []);

    await service.republishMissingLists();

    expect(await queue.listAll(), isEmpty);
  });

  test('sends nothing when no relay answers', () async {
    await cacheRelayList();
    await cache(dmRelayListKind, []);
    await outbox.stop();

    await service.republishMissingLists();

    expect(await queue.listAll(), isEmpty);
  });
}
