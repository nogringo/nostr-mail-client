import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:ndk/entities.dart';
import 'package:ndk/ndk.dart';
import 'package:ndk/shared/nips/nip01/bip340.dart';
import 'package:ndk/shared/nips/nip01/key_pair.dart';

import 'package:nmail_core/services/device_connectivity_service.dart';
import 'package:nmail_core/services/metadata_service.dart';

import '../helpers/test_relay.dart';

class _OnlineDevice implements DeviceConnectivityService {
  @override
  final isOffline = ValueNotifier(false);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  late TestRelay relay;
  late KeyPair author;
  late Ndk ndk;
  late MetadataService service;

  Future<Nip01Event> sign({
    required int kind,
    required int createdAt,
    List<List<String>> tags = const [],
    String content = '',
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

  setUp(() async {
    relay = await TestRelay.start();
    author = Bip340.generatePrivateKey();
    ndk = Ndk(
      NdkConfig(
        cache: MemCacheManager(),
        eventVerifier: Bip340EventVerifier(useIsolate: false),
        bootstrapRelays: const [],
        logLevel: LogLevel.off,
      ),
    );
    await ndk.config.cache.saveEvent(
      await sign(
        kind: Nip65.kKind,
        createdAt: 1000,
        tags: [
          ['r', relay.url],
        ],
      ),
    );
    await ndk.config.cache.saveEvent(
      await sign(
        kind: Metadata.kKind,
        createdAt: 1000,
        content: '{"name":"old"}',
      ),
    );
    relay.events.add(
      Nip01EventModel.fromEntity(
        await sign(
          kind: Metadata.kKind,
          createdAt: 2000,
          content: '{"name":"new"}',
        ),
      ).toJson(),
    );
    GetIt.I.registerSingleton<Ndk>(ndk);
    GetIt.I.registerSingleton<DeviceConnectivityService>(_OnlineDevice());
    service = MetadataService();
  });

  tearDown(() async {
    service.dispose();
    await GetIt.I.reset();
    await ndk.destroy();
    await relay.stop();
  });

  /// Every name [slot] shows, and the moment it shows the relay's.
  (List<String?>, Future<void>) follow(ValueListenable<Metadata?> slot) {
    final names = <String?>[];
    final updated = Completer<void>();
    slot.addListener(() {
      names.add(slot.value?.name);
      if (slot.value?.name == 'new' && !updated.isCompleted) {
        updated.complete();
      }
    });
    return (names, updated.future.timeout(const Duration(seconds: 5)));
  }

  test('shows the cached profile, then the newer one of the relays', () async {
    final (names, updated) = follow(service.of(author.publicKey));
    await updated;

    expect(names, ['old', 'new']);
  });

  test('does not notify when the same profile is read again', () async {
    final (names, updated) = follow(service.of(author.publicKey));
    await updated;
    await service.load(author.publicKey);

    final again = await service.loadMany([author.publicKey]);

    expect(again[author.publicKey]?.name, 'new');
    expect(names, ['old', 'new']);
  });
}
