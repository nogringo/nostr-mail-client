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
import 'package:nmail_core/widgets/folder_chip.dart';

EmailSummary _email({String subject = 'Mail de test 28/30'}) => EmailSummary(
  id: 'a',
  senderPubkey: '',
  senderKey: '',
  from: 'alice@example.com',
  fromName: 'Alice Example',
  to: [MailAddress('Me', 'me@example.com')],
  subject: subject,
  preview: 'Bonjour, ceci est le mail de test numéro 28.',
  date: DateTime.now().subtract(const Duration(hours: 2)),
  folder: 'trash',
  isRead: true,
  isStarred: false,
  isPublic: false,
  isBridged: false,
);

Future<void> _pumpTile(
  WidgetTester tester, {
  required bool isStacked,
  String searchQuery = '',
  EmailSummary? email,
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
              email: email ?? _email(),
              onTap: () {},
              isStacked: isStacked,
              searchQuery: searchQuery,
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pump();
}

List<InlineSpan> _pickedOutSpans(WidgetTester tester) => [
  for (final text in tester.widgetList<Text>(
    find.descendant(
      of: find.byType(EmailTile),
      matching: find.byWidgetPredicate(
        (widget) => widget is Text && widget.textSpan != null,
      ),
    ),
  ))
    for (final span in (text.textSpan! as TextSpan).children!)
      if (span.style?.backgroundColor != null) span,
];

/// The words the row picks out, line by line.
List<String> _pickedOut(WidgetTester tester) => [
  for (final span in _pickedOutSpans(tester)) span.toPlainText(),
];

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

    testWidgets('a $layout row names no folder outside a search', (
      tester,
    ) async {
      await _pumpTile(tester, isStacked: isStacked);

      expect(find.byType(FolderChip), findsNothing);
      expect(_pickedOut(tester), isEmpty);
    });

    testWidgets('a $layout row found by a search names its folder', (
      tester,
    ) async {
      await _pumpTile(tester, isStacked: isStacked, searchQuery: 'mail de tes');

      expect(
        find.descendant(
          of: find.byType(FolderChip),
          matching: find.text('Trash'),
        ),
        findsOneWidget,
      );
      expect(
        tester.getSemantics(find.byType(EmailTile)).label,
        contains('Trash'),
      );
      expect(tester.takeException(), isNull);
    });

    testWidgets('a $layout row picks out the words the search found', (
      tester,
    ) async {
      await _pumpTile(tester, isStacked: isStacked, searchQuery: 'mail de tes');

      expect(_pickedOut(tester), ['Mail de test', 'mail de test']);
    });

    testWidgets('a $layout row keeps words apart when others part them', (
      tester,
    ) async {
      await _pumpTile(tester, isStacked: isStacked, searchQuery: 'mail test');

      expect(_pickedOut(tester), ['Mail', 'test', 'mail', 'test']);
    });

    testWidgets('a $layout row leaves the found words in their own color', (
      tester,
    ) async {
      await _pumpTile(tester, isStacked: isStacked, searchQuery: 'mail');

      expect(_pickedOutSpans(tester).map((span) => span.style?.color), [
        null,
        null,
      ]);
    });
  }

  testWidgets('the placeholder of a missing subject is not picked out', (
    tester,
  ) async {
    await _pumpTile(
      tester,
      isStacked: true,
      searchQuery: 'no mail',
      email: _email(subject: ''),
    );

    expect(find.text('(No subject)'), findsOneWidget);
    expect(_pickedOut(tester), ['mail']);
  });
}
