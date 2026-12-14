import 'dart:typed_data';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/views/email/widgets/attachment_card_view.dart';
import 'package:nmail_core/views/email/widgets/share_button.dart';

Future<void> _pumpApp(WidgetTester tester, Widget home) => tester.pumpWidget(
  MaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: home,
  ),
);

Future<void> _pumpCard(WidgetTester tester) => _pumpApp(
  tester,
  Scaffold(
    body: Center(
      child: AttachmentCardView(
        filename: 'archive.zip',
        contentType: 'application/zip',
        size: 3,
        thumbnail: () async => null,
        load: () async => Uint8List(3),
      ),
    ),
  ),
);

Future<void> _rightClick(WidgetTester tester) async {
  await tester.tap(
    find.text('archive.zip'),
    buttons: kSecondaryButton,
    kind: PointerDeviceKind.mouse,
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('a long press offers to download or share', (tester) async {
    await _pumpCard(tester);
    await tester.longPress(find.text('archive.zip'));
    await tester.pumpAndSettle();

    expect(find.text('Download'), findsOneWidget);
    expect(find.text('Share'), findsOneWidget);
  }, variant: TargetPlatformVariant.only(TargetPlatform.android));

  testWidgets('a right click opens the same menu', (tester) async {
    await _pumpCard(tester);
    await _rightClick(tester);

    expect(find.text('Download'), findsOneWidget);
    expect(find.text('Share'), findsOneWidget);
  }, variant: TargetPlatformVariant.only(TargetPlatform.windows));

  testWidgets('Linux, which cannot share files, only offers to download', (
    tester,
  ) async {
    await _pumpCard(tester);
    await _rightClick(tester);

    expect(find.text('Download'), findsOneWidget);
    expect(find.text('Share'), findsNothing);
  }, variant: TargetPlatformVariant.only(TargetPlatform.linux));

  testWidgets('the share button passes where it sits on screen', (
    tester,
  ) async {
    Rect? origin;
    await _pumpApp(
      tester,
      Scaffold(
        appBar: AppBar(
          actions: [ShareButton(onShare: (rect) => origin = rect)],
        ),
      ),
    );

    await tester.tap(find.byType(ShareButton));
    expect(origin, tester.getRect(find.byType(ShareButton)));
  });
}
