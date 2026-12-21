import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:ndk/ndk.dart';
import 'package:nostr_mail/nostr_mail.dart'
    show NostrMailClient, PublicSettings;
import 'package:sembast/sembast_memory.dart';

import 'package:nmail_core/controllers/settings_controller.dart';
import 'package:nmail_core/services/nostr_mail_service.dart';
import 'package:nmail_core/services/storage_service.dart';
import 'package:nmail_core/services/theme_service.dart';

const _pubkey =
    '3bf0c63fcb93463407af97a5e5ee64fa883d107ef9e558472c4eb9aaaefa459d';

/// Keeps the public settings of the account in memory.
class _FakeMailClient implements NostrMailClient {
  _FakeMailClient(this.stored);

  PublicSettings? stored;
  final published = <bool?>[];

  @override
  Future<PublicSettings?> fetchPublicSettings(String pubkey) async => stored;

  @override
  Future<void> updatePublicSettings({bool? preferNostr, String? pubkey}) async {
    published.add(preferNostr);
    stored = (stored ?? PublicSettings()).copyWith(preferNostr: preferNostr);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeNostrMailService extends NostrMailService {
  _FakeNostrMailService(this._client);

  final NostrMailClient _client;

  @override
  NostrMailClient get client => _client;

  @override
  String? getPublicKey() => _pubkey;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Ndk ndk;

  setUp(() async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('app.nostrmail.client/native'),
          (_) async => false,
        );
    ndk = Ndk(
      NdkConfig(
        cache: MemCacheManager(),
        eventVerifier: Bip340EventVerifier(useIsolate: false),
        bootstrapRelays: const [],
        logLevel: LogLevel.off,
      ),
    );
    GetIt.I.registerSingleton<Ndk>(ndk);
    GetIt.I.registerSingleton(
      StorageService()
        ..db = await newDatabaseFactoryMemory().openDatabase('settings'),
    );
    GetIt.I.registerSingleton(ThemeService());
  });

  tearDown(() async {
    await GetIt.I.reset();
    await ndk.destroy();
  });

  Future<SettingsController> start(_FakeMailClient client) async {
    GetIt.I.registerSingleton<NostrMailService>(_FakeNostrMailService(client));
    final settings = await SettingsController().init();
    await pumpEventQueue();
    return settings;
  }

  test('turns it on for an account that never published it', () async {
    final client = _FakeMailClient(null);

    final settings = await start(client);

    expect(client.published, [true]);
    expect(settings.preferNostr.value, isTrue);
  });

  test('leaves an account that turned it off on SMTP', () async {
    final client = _FakeMailClient(PublicSettings(preferNostr: false));

    final settings = await start(client);

    expect(client.published, isEmpty);
    expect(settings.preferNostr.value, isFalse);
  });
}
