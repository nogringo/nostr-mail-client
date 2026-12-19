import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:ndk/ndk.dart';

import 'package:nmail_core/controllers/auth_controller.dart';
import 'package:nmail_core/controllers/inbox_controller.dart';
import 'package:nmail_core/controllers/mailboxes_controller.dart';
import 'package:nmail_core/controllers/settings_controller.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/services/address_book_service.dart';
import 'package:nmail_core/services/notification_service.dart';
import 'package:nmail_core/services/nostr_mail_service.dart';
import 'package:nmail_core/services/storage_service.dart';
import 'package:nmail_core/services/theme_service.dart';
import 'package:nmail_core/views/inbox/widgets/inbox_desktop_app_bar.dart';
import 'package:nmail_core/views/inbox/widgets/search_field.dart';
import 'package:nmail_core/views/shared/layout_constants.dart';

Future<void> _pumpAppBar(
  WidgetTester tester, {
  required bool hasReadingPane,
}) async {
  tester.view.physicalSize = const Size(1400, 400);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
  GetIt.I<SettingsController>().readingPane.value = hasReadingPane;

  await tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('en'),
      theme: ThemeData(useMaterial3: true),
      home: Scaffold(
        body: Align(
          alignment: Alignment.topLeft,
          child: SizedBox(
            width: hasReadingPane ? LayoutConstants.readingPaneListWidth : 1150,
            child: const InboxDesktopAppBar(),
          ),
        ),
      ),
    ),
  );
  await tester.pump();
}

final _refreshButton = find.byTooltip('Refresh');
final _readingPaneButton = find.byIcon(Icons.vertical_split);

void main() {
  late Ndk ndk;

  setUp(() {
    ndk = Ndk(
      NdkConfig(
        cache: MemCacheManager(),
        eventVerifier: Bip340EventVerifier(useIsolate: false),
        bootstrapRelays: const [],
        logLevel: LogLevel.off,
      ),
    );
    GetIt.I.registerSingleton<Ndk>(ndk);
    GetIt.I.registerSingleton(StorageService());
    GetIt.I.registerSingleton(NotificationService());
    GetIt.I.registerSingleton(NostrMailService());
    GetIt.I.registerSingleton(AddressBookService());
    GetIt.I.registerSingleton(ThemeService());
    GetIt.I.registerSingleton(SettingsController());
    GetIt.I.registerSingleton(
      AuthController()..activePubkey.value = 'f' * 64,
      dispose: (controller) => controller.dispose(),
    );
    GetIt.I.registerSingleton(
      MailboxesController(),
      dispose: (controller) => controller.dispose(),
    );
    GetIt.I.registerSingleton(
      InboxController(),
      dispose: (controller) => controller.dispose(),
    );
  });

  tearDown(() async {
    await GetIt.I.reset();
    await ndk.destroy();
  });

  testWidgets('a search beside the reading pane takes the whole bar', (
    tester,
  ) async {
    await _pumpAppBar(tester, hasReadingPane: true);
    expect(_refreshButton, findsOneWidget);
    expect(_readingPaneButton, findsOneWidget);

    await tester.tap(find.byTooltip('Search'));
    await tester.pump();

    expect(_refreshButton, findsNothing);
    expect(_readingPaneButton, findsNothing);
    expect(
      tester.getSize(find.byType(SearchField)).width,
      LayoutConstants.readingPaneListWidth - 16,
    );

    await tester.tap(find.byTooltip('Close search'));
    await tester.pump();

    expect(_refreshButton, findsOneWidget);
    expect(_readingPaneButton, findsOneWidget);
  });

  testWidgets('a search over the full-width list keeps the buttons', (
    tester,
  ) async {
    await _pumpAppBar(tester, hasReadingPane: false);

    await tester.tap(find.byTooltip('Search'));
    await tester.pump();

    expect(_refreshButton, findsOneWidget);
    expect(find.byIcon(Icons.vertical_split_outlined), findsOneWidget);
  });
}
