import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:nmail_core/controllers/settings_controller.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/services/address_book_service.dart';
import 'package:nmail_core/services/storage_service.dart';
import 'package:nmail_core/services/theme_service.dart';
import 'package:nmail_core/views/email/attached_email_controller.dart';
import 'package:nmail_core/views/email/attached_email_view.dart';
import 'package:nmail_core/widgets/controller_builder.dart';

final _receipt =
    'From: Shop <shop@example.test>\r\n'
    'To: me@example.test\r\n'
    'Cc: bank@example.test\r\n'
    'Subject: Receipt\r\n'
    'Date: Mon, 14 Dec 2026 10:00:00 +0100\r\n'
    'Content-Type: multipart/mixed; boundary="B"\r\n'
    '\r\n'
    '--B\r\n'
    'Content-Type: text/plain; charset=utf-8\r\n'
    '\r\n'
    'See attached.\r\n'
    '--B\r\n'
    'Content-Type: application/pdf; name="receipt.pdf"\r\n'
    'Content-Disposition: attachment; filename="receipt.pdf"\r\n'
    'Content-Transfer-Encoding: base64\r\n'
    '\r\n'
    '${base64.encode(utf8.encode('%PDF-1.4'))}\r\n'
    '--B\r\n'
    'Content-Type: message/rfc822\r\n'
    'Content-Disposition: attachment\r\n'
    '\r\n'
    'From: bank@example.test\r\n'
    'Subject: Statement\r\n'
    '\r\n'
    'Your statement.\r\n'
    '--B--\r\n';

final _newsletter =
    'From: news@example.test\r\n'
    'Subject: News\r\n'
    'Content-Type: text/html; charset=utf-8\r\n'
    '\r\n'
    '<style>body { background: url(https://example.test/bg.png) #123456 }'
    '</style><p>Hello</p>\r\n';

Future<void> _pump(WidgetTester tester, Future<Uint8List?> data) async {
  late AttachedEmailController controller;
  await tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: ControllerBuilder(
        create: () => controller = AttachedEmailController(data),
        builder: (context, controller) => AttachedEmailView(
          filename: 'receipt.eml',
          controller: controller,
          onDownload: () {},
        ),
      ),
    ),
  );
  // The email is parsed on another isolate, whose result reaches the test only
  // through real time, then a pump to run what awaited it.
  while (controller.isLoading) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 10)),
    );
    await tester.pump();
  }
  await tester.pumpAndSettle();
}

void main() {
  setUp(() {
    GetIt.I.registerSingleton(StorageService());
    GetIt.I.registerSingleton(ThemeService());
    GetIt.I.registerSingleton(SettingsController());
    GetIt.I.registerSingleton(AddressBookService());
  });

  tearDown(() => GetIt.I.reset());

  testWidgets('shows an attached email with its own attachments', (
    tester,
  ) async {
    await _pump(tester, Future.value(utf8.encode(_receipt)));

    expect(find.text('Receipt'), findsOneWidget);
    expect(find.text('Shop'), findsOneWidget);
    expect(find.textContaining('See attached.'), findsOneWidget);
    expect(find.text('receipt.pdf'), findsOneWidget);
    expect(find.text('email.eml'), findsOneWidget);
    expect(find.byIcon(Icons.code), findsOneWidget);

    expect(find.text('bank@example.test'), findsNothing);
    await tester.tap(find.byTooltip('Show recipients'));
    await tester.pumpAndSettle();
    expect(find.text('bank@example.test'), findsOneWidget);
  });

  test('lets CSS backgrounds in once images are loaded', () async {
    final controller = AttachedEmailController(
      Future.value(utf8.encode(_newsletter)),
    );
    final loaded = Completer<void>();
    controller.addListener(loaded.complete);
    await loaded.future;
    controller.removeListener(loaded.complete);
    expect(controller.emailHtml!.html, isNot(contains('bg.png')));

    await controller.loadImages();
    expect(controller.showImages, isTrue);
    expect(controller.emailHtml!.html, contains('bg.png'));
    controller.dispose();
  });

  testWidgets('says so when the attachment cannot be loaded', (tester) async {
    await _pump(tester, Future.value());

    expect(find.text('Email content could not be loaded'), findsOneWidget);
    expect(find.byIcon(Icons.code), findsNothing);
  });
}
