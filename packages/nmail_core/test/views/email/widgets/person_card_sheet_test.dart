import 'package:enough_mail_plus/enough_mail.dart' show MailAddress;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:nmail_core/controllers/settings_controller.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/models/email_person.dart';
import 'package:nmail_core/services/address_book_service.dart';
import 'package:nmail_core/services/storage_service.dart';
import 'package:nmail_core/services/theme_service.dart';
import 'package:nmail_core/views/email/widgets/person_card_actions.dart';
import 'package:nmail_core/views/email/widgets/person_card_sheet.dart';

void main() {
  setUp(() {
    GetIt.I.registerSingleton(StorageService());
    GetIt.I.registerSingleton(ThemeService());
    GetIt.I.registerSingleton(SettingsController());
    GetIt.I.registerSingleton(AddressBookService());
  });

  tearDown(() => GetIt.I.reset());

  for (final size in const [Size(360, 640), Size(411, 923), Size(592, 360)]) {
    testWidgets('reaches the last action on a '
        '${size.width.toInt()}x${size.height.toInt()} screen', (tester) async {
      const statusBar = 24.0;
      tester.view
        ..physicalSize = size
        ..devicePixelRatio = 1
        ..padding = const FakeViewPadding(top: statusBar, bottom: 24)
        ..viewPadding = const FakeViewPadding(top: statusBar, bottom: 24);
      addTearDown(tester.view.reset);
      int? pressed;

      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (context) => TextButton(
              onPressed: () => showPersonCardSheet(
                context,
                const EmailPerson.email(MailAddress(null, 'shop@example.test')),
                (_, _) => [
                  // As many as a recipient chip can offer.
                  for (var i = 1; i <= 8; i++)
                    PersonCardAction(
                      icon: Icons.copy_outlined,
                      label: 'Action $i',
                      onPressed: () => pressed = i,
                    ),
                ],
              ),
              child: const Text('Open'),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      expect(
        tester.getTopLeft(find.byType(BottomSheet)).dy,
        greaterThanOrEqualTo(statusBar),
      );

      final last = find.text('Action 8');
      await tester.ensureVisible(last);
      await tester.pumpAndSettle();
      await tester.tap(last);
      await tester.pumpAndSettle();

      expect(pressed, 8);
      expect(find.byType(BottomSheet), findsNothing);
    });
  }
}
