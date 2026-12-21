import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:nmail_core/controllers/email_delivery_controller.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/models/mailbox.dart';
import 'package:nmail_core/views/email/email_controller.dart';
import 'package:nmail_core/views/email/widgets/mobile_actions_bar.dart';
import 'package:nostr_mail/nostr_mail.dart';

class _Summary extends Fake implements EmailSummary {
  @override
  bool get isDownloaded => true;
}

class _EmailController extends Fake
    with ChangeNotifier
    implements EmailController {
  bool sourceShown = false;

  @override
  Mailbox? get mailbox => Mailbox.inbox;

  @override
  Email? get email => null;

  @override
  EmailSummary? get summary => _Summary();

  @override
  EmailDeliveryController? get delivery => null;

  @override
  bool get shouldShowReplyAll => true;

  @override
  bool get isFromMe => false;

  @override
  bool get isEmailRead => true;

  @override
  Future<void> showEmailSource() async => sourceShown = true;
}

void main() {
  tearDown(() => GetIt.I.reset());

  for (final size in const [Size(360, 640), Size(411, 923), Size(592, 360)]) {
    testWidgets('reaches the last of the more options on a '
        '${size.width.toInt()}x${size.height.toInt()} screen', (tester) async {
      const statusBar = 24.0;
      tester.view
        ..physicalSize = size
        ..devicePixelRatio = 1
        ..padding = const FakeViewPadding(top: statusBar, bottom: 24)
        ..viewPadding = const FakeViewPadding(top: statusBar, bottom: 24);
      addTearDown(tester.view.reset);
      final controller = _EmailController();
      GetIt.I.registerSingleton<EmailController>(controller);

      await tester.pumpWidget(
        const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(bottomNavigationBar: MobileActionsBar()),
        ),
      );
      await tester.tap(find.byTooltip('More options'));
      await tester.pumpAndSettle();
      expect(
        tester.getTopLeft(find.byType(BottomSheet)).dy,
        greaterThanOrEqualTo(statusBar),
      );

      final viewSource = find.text('View source');
      await tester.ensureVisible(viewSource);
      await tester.pumpAndSettle();
      await tester.tap(viewSource);
      await tester.pumpAndSettle();

      expect(controller.sourceShown, isTrue);
      expect(find.byType(BottomSheet), findsNothing);
    });
  }
}
