import 'package:enough_mail_plus/enough_mail.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:ndk/ndk.dart';
import 'package:nostr_mail/nostr_mail.dart';

import 'package:nmail_core/controllers/auth_controller.dart';
import 'package:nmail_core/controllers/inbox_controller.dart';
import 'package:nmail_core/controllers/mailboxes_controller.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/services/address_book_service.dart';
import 'package:nmail_core/services/notification_service.dart';
import 'package:nmail_core/services/nostr_mail_service.dart';
import 'package:nmail_core/services/storage_service.dart';
import 'package:nmail_core/views/inbox/widgets/email_tile.dart';

/// Wide enough for the one-line row.
const _windowWidth = 1400.0;

final _email = EmailSummary(
  id: 'a',
  senderPubkey: '',
  senderKey: '',
  from: 'alice@example.com',
  fromName: 'Alice Example',
  to: [MailAddress('Me', 'me@example.com')],
  subject: 'Subject',
  preview: 'Here is the summary you asked for last week.',
  date: DateTime.now().subtract(const Duration(hours: 2)),
  folder: 'inbox',
  isRead: true,
  isStarred: false,
  isPublic: false,
  isBridged: false,
);

Future<void> _pumpTile(
  WidgetTester tester, {
  bool isStacked = false,
  bool isOpen = false,
}) async {
  tester.view.physicalSize = const Size(_windowWidth, 400);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);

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
            width: 380,
            child: EmailTile(
              email: _email,
              onTap: () {},
              isStacked: isStacked,
              isOpen: isOpen,
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pump();
}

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

  testWidgets('a wide window gives the row one line', (tester) async {
    await _pumpTile(tester);

    expect(find.byType(ListTile), findsNothing);
  });

  // The window stays wide while the reading pane narrows the list.
  testWidgets('a row beside the reading pane stacks its lines', (tester) async {
    await _pumpTile(tester, isStacked: true);

    expect(find.byType(ListTile), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the row of the open email is highlighted', (tester) async {
    await _pumpTile(tester, isStacked: true, isOpen: true);

    final scheme = Theme.of(tester.element(find.byType(EmailTile))).colorScheme;
    expect(
      tester.widget<ListTile>(find.byType(ListTile)).tileColor,
      scheme.secondaryContainer,
    );
  });
}
