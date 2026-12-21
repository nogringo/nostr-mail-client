import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:ndk/ndk.dart';
import 'package:sembast/sembast_memory.dart' hide Finder;

import 'package:nmail_core/config/nostr_config.dart';
import 'package:nmail_core/controllers/settings_controller.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/services/storage_service.dart';
import 'package:nmail_core/services/theme_service.dart';
import 'package:nmail_core/utils/nostr_utils.dart';
import 'package:nmail_core/views/settings/widgets/scheduler_dvms_section.dart';

const _pubkey =
    '3bf0c63fcb93463407af97a5e5ee64fa883d107ef9e558472c4eb9aaaefa459d';

void main() {
  late StorageService storage;

  final defaultDvm = find.text(shortNpub(NostrConfig.schedulerDvm));
  final ownDvm = find.text(shortNpub(_pubkey));
  final removeButtons = find.byTooltip('Remove');

  setUp(() async {
    storage = StorageService()
      ..db = await newDatabaseFactoryMemory().openDatabase('settings');
    GetIt.I.registerSingleton(storage);
    GetIt.I.registerSingleton(ThemeService());
    GetIt.I.registerSingleton(SettingsController());
  });

  tearDown(() => GetIt.I.reset());

  Future<void> pump(WidgetTester tester) => tester.pumpWidget(
    const MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: Locale('en'),
      home: Scaffold(body: SchedulerDvmsSection()),
    ),
  );

  /// Taps [finder], whose handler writes to the settings store.
  Future<void> tapAndSave(WidgetTester tester, Finder finder) async {
    await tester.runAsync(() async {
      await tester.tap(finder);
      await Future<void>.delayed(const Duration(milliseconds: 50));
    });
    await tester.pumpAndSettle();
  }

  Future<void> add(WidgetTester tester, String reference) async {
    await tester.tap(find.text('Add a scheduling service'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), reference);
    await tester.pump();
    await tapAndSave(tester, find.text('Add'));
  }

  Future<List?> saved(WidgetTester tester) =>
      tester.runAsync<List?>(() => storage.getSetting<List>('scheduler_dvms'));

  testWidgets('keeps the default beside an added DVM', (tester) async {
    await pump(tester);
    expect(defaultDvm, findsOneWidget);
    expect(removeButtons, findsNothing);

    final npub = Nip19.encodePubKey(_pubkey);
    await add(tester, npub);
    expect(defaultDvm, findsOneWidget);
    expect(ownDvm, findsOneWidget);
    expect(removeButtons, findsNWidgets(2));
    expect(await saved(tester), [
      Nip19.encodePubKey(NostrConfig.schedulerDvm),
      npub,
    ]);
  });

  testWidgets('adding a known DVM again only changes its relays', (
    tester,
  ) async {
    await pump(tester);
    await add(tester, Nip19.encodePubKey(_pubkey));
    await add(
      tester,
      Nip19.encodeNprofile(pubkey: _pubkey, relays: ['wss://dvm.example.com']),
    );

    expect(ownDvm, findsOneWidget);
    expect(find.text('dvm.example.com'), findsOneWidget);
  });

  testWidgets('removes the default, offers it back, and never ends up empty', (
    tester,
  ) async {
    await pump(tester);
    await add(tester, Nip19.encodePubKey(_pubkey));

    await tapAndSave(tester, removeButtons.first);
    expect(defaultDvm, findsNothing);
    expect(find.widgetWithText(ActionChip, 'Default service'), findsOneWidget);

    await tapAndSave(tester, removeButtons);
    expect(ownDvm, findsNothing);
    expect(defaultDvm, findsOneWidget);
    expect(find.byType(ActionChip), findsNothing);
    expect(await saved(tester), isNull);
  });

  testWidgets('refuses what is not a DVM', (tester) async {
    await pump(tester);
    await tester.tap(find.text('Add a scheduling service'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'wss://dvm.example.com');
    await tester.pump();

    expect(find.text('Enter an npub or an nprofile'), findsOneWidget);
    expect(
      tester.widget<TextButton>(find.widgetWithText(TextButton, 'Add')),
      isA<TextButton>().having((b) => b.onPressed, 'onPressed', isNull),
    );
  });
}
