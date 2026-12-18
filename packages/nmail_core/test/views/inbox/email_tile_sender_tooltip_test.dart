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

const _longName =
    'Alexandra Montgomery-Fitzgerald of the Northern Accounting Office';

EmailSummary _emailFrom(String fromName) => EmailSummary(
  id: 'a',
  senderPubkey: '',
  senderKey: '',
  from: 'alice@example.com',
  fromName: fromName,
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
  WidgetTester tester,
  String fromName, {
  required bool isStacked,
}) async {
  tester.view.physicalSize = const Size(1400, 400);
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
            width: isStacked ? 380 : 1000,
            child: EmailTile(
              email: _emailFrom(fromName),
              onTap: () {},
              isStacked: isStacked,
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

  for (final isStacked in [false, true]) {
    final layout = isStacked ? 'stacked' : 'one-line';

    testWidgets('a sender name that fits has no tooltip, $layout row', (
      tester,
    ) async {
      await _pumpTile(tester, 'Alice', isStacked: isStacked);

      expect(find.text('Alice'), findsOneWidget);
      expect(find.byTooltip('Alice'), findsNothing);
    });

    testWidgets('a sender name cut short has a tooltip, $layout row', (
      tester,
    ) async {
      await _pumpTile(tester, _longName, isStacked: isStacked);

      expect(find.byTooltip(_longName), findsOneWidget);
    });
  }
}
