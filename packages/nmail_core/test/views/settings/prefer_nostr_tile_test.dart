import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:ndk/ndk.dart';
import 'package:nostr_mail/nostr_mail.dart' show NostrMailClient;
import 'package:sembast/sembast_memory.dart' hide Finder;

import 'package:nmail_core/controllers/settings_controller.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/services/nostr_mail_service.dart';
import 'package:nmail_core/services/storage_service.dart';
import 'package:nmail_core/services/theme_service.dart';
import 'package:nmail_core/views/settings/widgets/prefer_nostr_tile.dart';

const _pubkey =
    '3bf0c63fcb93463407af97a5e5ee64fa883d107ef9e558472c4eb9aaaefa459d';

/// Records what the account publishes in its public settings.
class _FakeMailClient implements NostrMailClient {
  final published = <(bool?, String?)>[];

  /// Makes the next updates fail, as when no relay answers.
  bool isUnreachable = false;

  @override
  Future<void> updatePublicSettings({bool? preferNostr, String? pubkey}) async {
    if (isUnreachable) throw StateError('No relay answered');
    published.add((preferNostr, pubkey));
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
  late _FakeMailClient client;
  late SettingsController settings;
  late Ndk ndk;

  setUp(() async {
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
    client = _FakeMailClient();
    GetIt.I.registerSingleton<NostrMailService>(_FakeNostrMailService(client));
    GetIt.I.registerSingleton(ThemeService());
    settings = GetIt.I.registerSingleton(SettingsController());
  });

  tearDown(() async {
    await GetIt.I.reset();
    await ndk.destroy();
  });

  Future<void> pump(WidgetTester tester) => tester.pumpWidget(
    const MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: Locale('en'),
      home: Scaffold(body: PreferNostrTile(index: 0, count: 1)),
    ),
  );

  SwitchListTile tile(WidgetTester tester) =>
      tester.widget(find.byType(SwitchListTile));

  testWidgets('cannot change until the settings are read', (tester) async {
    await pump(tester);
    expect(tile(tester).onChanged, isNull);

    settings.preferNostr.value = false;
    await tester.pump();
    expect(tile(tester).onChanged, isNotNull);
  });

  testWidgets('publishes the choice for the active account', (tester) async {
    settings.preferNostr.value = false;
    await pump(tester);

    await tester.tap(find.byType(SwitchListTile));
    await tester.pumpAndSettle();

    expect(tile(tester).value, isTrue);
    expect(client.published, [(true, _pubkey)]);
  });

  testWidgets('turns back off when it could not be published', (tester) async {
    settings.preferNostr.value = false;
    client.isUnreachable = true;
    await pump(tester);

    await tester.tap(find.byType(SwitchListTile));
    await tester.pumpAndSettle();

    expect(tile(tester).value, isFalse);
    expect(find.text('Could not save. Try again.'), findsOneWidget);
    await tester.pump(const Duration(seconds: 10));
    await tester.pumpAndSettle();
  });
}
