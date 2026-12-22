import 'dart:io';

import 'package:broadcast_queue_shim_for_ndk/broadcast_queue_shim_for_ndk.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:ndk/entities.dart';
import 'package:ndk/ndk.dart';
import 'package:ndk/shared/nips/nip01/bip340.dart';
import 'package:sembast/sembast_memory.dart';

import 'package:nmail_core/controllers/auth_controller.dart';
import 'package:nmail_core/controllers/profile_controller.dart';
import 'package:nmail_core/services/device_connectivity_service.dart';
import 'package:nmail_core/services/metadata_service.dart';
import 'package:nmail_core/utils/profile_notifier.dart';

import '../helpers/test_relay.dart';

class _OnlineDevice implements DeviceConnectivityService {
  @override
  final isOffline = ValueNotifier(false);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _LoggedInAuth implements AuthController {
  _LoggedInAuth(this.publicKey);

  @override
  final String publicKey;

  @override
  final userMetadata = ProfileNotifier();

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  // The test binding refuses every connection, the local relay's included.
  HttpOverrides.global = null;

  test('a saved profile shows at once everywhere it was loaded', () async {
    final relay = await TestRelay.start();
    final keys = Bip340.generatePrivateKey();
    final signer = Bip340EventSigner(
      privateKey: keys.privateKey,
      publicKey: keys.publicKey,
    );
    final ndk = Ndk(
      NdkConfig(
        cache: MemCacheManager(),
        eventVerifier: Bip340EventVerifier(useIsolate: false),
        bootstrapRelays: const [],
        logLevel: LogLevel.off,
      ),
    );
    ndk.accounts.loginPrivateKey(
      pubkey: keys.publicKey,
      privkey: keys.privateKey!,
    );
    for (final (kind, tags, content) in [
      (
        Nip65.kKind,
        [
          ['r', relay.url],
        ],
        '',
      ),
      (Metadata.kKind, <List<String>>[], '{"display_name":"Old"}'),
    ]) {
      await ndk.config.cache.saveEvent(
        await signer.sign(
          Nip01Event(
            pubKey: keys.publicKey,
            kind: kind,
            tags: tags,
            content: content,
            createdAt: 1000,
          ),
        ),
      );
    }

    final auth = _LoggedInAuth(keys.publicKey);
    GetIt.I.registerSingleton<Ndk>(ndk);
    GetIt.I.registerSingleton<DeviceConnectivityService>(_OnlineDevice());
    GetIt.I.registerSingleton<AuthController>(auth);
    GetIt.I.registerSingleton(
      OfflineBroadcast(
        db: await newDatabaseFactoryMemory().openDatabase('app'),
        relayListFn: (_, _, _) async => UrlListLookup.found([relay.url]),
        broadcastFn: (event, _) => ndk.broadcast.broadcast(
          nostrEvent: event,
          specificRelays: [relay.url],
        ),
      ),
      dispose: (queue) => queue.dispose(),
    );
    final service = GetIt.I.registerSingleton(MetadataService());
    final controller = ProfileController();
    addTearDown(() async {
      controller.dispose();
      service.dispose();
      await GetIt.I.reset();
      await ndk.destroy();
      await relay.stop();
    });

    final slot = service.of(keys.publicKey);
    while (controller.isLoading || slot.value == null) {
      await Future<void>.delayed(const Duration(milliseconds: 5));
    }
    expect(slot.value?.displayName, 'Old');
    final headerNames = <String?>[];
    auth.userMetadata.addListener(
      () => headerNames.add(auth.userMetadata.value?.displayName),
    );

    controller.displayNameController.text = 'New';
    await controller.saveProfile();

    expect(slot.value?.displayName, 'New');
    expect(headerNames, ['New']);
  });
}
