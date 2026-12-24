import 'package:broadcast_queue_shim_for_ndk/broadcast_queue_shim_for_ndk.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:ndk/entities.dart';
import 'package:ndk/ndk.dart';
import 'package:ndk/shared/nips/nip01/bip340.dart';
import 'package:ndk_drift/ndk_drift.dart';
import 'package:ndk_flutter/ndk_flutter.dart';

import 'package:nmail_core/config/nostr_config.dart';
import 'package:nmail_core/controllers/auth_controller.dart';
import 'package:nmail_core/controllers/nip65_relays_controller.dart';
import 'package:nmail_core/controllers/settings_controller.dart';
import 'package:nmail_core/services/nostr_mail_service.dart';

import '../helpers/recording_broadcast.dart';

class _Mail implements NostrMailService {
  _Mail(this._ndk);

  final Ndk _ndk;

  @override
  Future<void> resetForAccountChange() async {}

  @override
  Future<void> activateForCurrentAccount() async {}

  @override
  Future<Map<String, ReadWriteMarker>> getNip65Relays() async =>
      (await _ndk.config.cache.loadUserRelayList(
        _ndk.accounts.getPublicKey()!,
      ))!.relays;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Settings implements SettingsController {
  @override
  Future<void> reloadSyncedSettings() async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Accounts implements NdkFlutter {
  @override
  Future<void> saveAccountsState() async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Ndk ndk;
  late RecordingBroadcast queue;

  setUp(() {
    final database = NdkCacheDatabase.forTesting(NativeDatabase.memory());
    ndk = Ndk(
      NdkConfig(
        cache: DriftCacheManager(database),
        eventVerifier: Bip340EventVerifier(useIsolate: false),
        bootstrapRelays: const [],
        logLevel: LogLevel.off,
      ),
    );
    queue = RecordingBroadcast(ndk);
    GetIt.I.registerSingleton(ndk);
    GetIt.I.registerSingleton<OfflineBroadcast>(queue);
    GetIt.I.registerSingleton<NostrMailService>(_Mail(ndk));
    GetIt.I.registerSingleton<SettingsController>(_Settings());
    GetIt.I.registerSingleton<NdkFlutter>(_Accounts());
    addTearDown(() async {
      await GetIt.I.reset();
      await ndk.destroy();
      await database.close();
    });
  });

  test('a new account publishes every list on its write relays', () async {
    final auth = AuthController();
    addTearDown(auth.dispose);
    auth.usernameController.text = 'Paul';

    await auth.register();

    expect(queue.relaysByKind.keys, {
      Metadata.kKind,
      Nip65.kKind,
      dmRelayListKind,
      blossomServerListKind,
      privateRelayListKind,
    });
    for (final MapEntry(key: kind, value: relays)
        in queue.relaysByKind.entries) {
      expect(
        relays,
        containsAll(NostrConfig.recommendedInboxOutboxRelays),
        reason: 'kind $kind',
      );
    }
    expect(auth.needsRelayListSetup.value, isFalse);
  });

  test('an edited relay list reaches the relays it adds', () async {
    final keys = Bip340.generatePrivateKey();
    ndk.accounts.loginPrivateKey(
      pubkey: keys.publicKey,
      privkey: keys.privateKey!,
    );
    await ndk.config.cache.saveEvent(
      await ndk.accounts.getLoggedAccount()!.signer.sign(
        Nip01Event(
          pubKey: keys.publicKey,
          kind: Nip65.kKind,
          createdAt: 1000,
          tags: [
            ['r', 'wss://old.example.com'],
          ],
          content: '',
        ),
      ),
    );
    final controller = Nip65RelaysController();
    addTearDown(controller.dispose);
    while (controller.relays == null) {
      await Future<void>.delayed(const Duration(milliseconds: 5));
    }

    controller.addRecommendedRelay('wss://new.example.com');
    await controller.saveChanges();

    expect(queue.relaysByKind[Nip65.kKind], contains('wss://new.example.com'));
    final cached = await ndk.config.cache.loadUserRelayList(keys.publicKey);
    expect(cached!.relays.keys, contains('wss://new.example.com'));
  });
}
