import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nmail_core/controllers/email_delivery_controller.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/views/email/widgets/delivery_details_sheet.dart';
import 'package:nostr_mail/nostr_mail.dart';

const _refusal = 'HTTP 415: Server does not accept image/jpeg blobs';

class _Delivery extends Fake
    with ChangeNotifier
    implements EmailDeliveryController {
  @override
  EmailDelivery? get delivery => null;

  @override
  bool get isDeviceOffline => false;

  @override
  List<RecipientDelivery> get recipients => const [
    RecipientDelivery(
      pubkey: 'bridge',
      smtpAddresses: ['alice@example.test'],
      relays: [
        UrlDelivery(
          url: 'wss://relay.example.test',
          status: DeliveryStatus.failed,
          error: _refusal,
        ),
      ],
    ),
  ];
}

void main() {
  testWidgets('the refusal of a server can be copied', (tester) async {
    String? clipboard;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') {
          clipboard = (call.arguments as Map)['text'] as String;
        }
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: DeliveryDetailsSheet(delivery: _Delivery())),
      ),
    );

    final error = tester.renderObject<RenderParagraph>(
      find.descendant(of: find.text(_refusal), matching: find.byType(RichText)),
    );
    final box = error.localToGlobal(Offset.zero) & error.size;
    final mouse = await tester.startGesture(
      box.centerLeft,
      kind: PointerDeviceKind.mouse,
    );
    await tester.pump();
    await mouse.moveTo(box.centerRight);
    await tester.pump();
    await mouse.up();
    await tester.pump();

    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyC);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await tester.pump();

    expect(clipboard, _refusal);
  });
}
