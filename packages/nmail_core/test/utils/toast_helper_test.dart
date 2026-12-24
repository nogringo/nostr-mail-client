import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/utils/toast_helper.dart';
import 'package:toastification/toastification.dart';

void main() {
  for (final width in const [320.0, 1280.0]) {
    testWidgets('an error toast copies its text on a ${width.toInt()} px '
        'window', (tester) async {
      tester.view
        ..physicalSize = Size(width, 800)
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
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
      final navigatorKey = GlobalKey<NavigatorState>();

      await tester.pumpWidget(
        ToastificationWrapper(
          child: MaterialApp(
            navigatorKey: navigatorKey,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const Scaffold(),
          ),
        ),
      );
      ToastHelper.error(
        navigatorKey.currentContext!,
        'Failed to send',
        description: 'HTTP 415: Server does not accept image/jpeg blobs',
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Copy'));
      await tester.pumpAndSettle();
      expect(
        clipboard,
        'Failed to send\nHTTP 415: Server does not accept image/jpeg blobs',
      );
      expect(find.byIcon(Icons.check), findsOneWidget);

      await tester.tap(find.byTooltip('Close'));
      await tester.pumpAndSettle(const Duration(seconds: 1));
      expect(find.text('Failed to send'), findsNothing);
    });
  }

  final toasts = {
    'success': ToastHelper.success,
    'error': ToastHelper.error,
    'info': ToastHelper.info,
  };
  for (final MapEntry(key: type, value: show) in toasts.entries) {
    for (final brightness in Brightness.values) {
      testWidgets('the $type toast follows the ${brightness.name} theme', (
        tester,
      ) async {
        final colorScheme = ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: brightness,
        );
        final navigatorKey = GlobalKey<NavigatorState>();
        await tester.pumpWidget(
          ToastificationWrapper(
            child: MaterialApp(
              navigatorKey: navigatorKey,
              theme: ThemeData.from(colorScheme: colorScheme),
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: const Scaffold(),
            ),
          ),
        );
        show(navigatorKey.currentContext!, 'Title', description: 'Details');
        await tester.pumpAndSettle();

        final title = find.text('Title');
        final card = tester
            .widgetList<Container>(
              find.ancestor(of: title, matching: find.byType(Container)),
            )
            .map((container) => container.decoration)
            .whereType<BoxDecoration>()
            .first;
        expect(
          card.color,
          isSameColorAs(switch (brightness) {
            Brightness.dark => colorScheme.surfaceContainerHigh,
            Brightness.light => colorScheme.surfaceContainerLowest,
          }),
        );
        expect(
          DefaultTextStyle.of(tester.element(title)).style.color,
          isSameColorAs(colorScheme.onSurface),
        );

        toastification.dismissAll(delayForAnimation: false);
        await tester.pumpAndSettle(const Duration(seconds: 1));
      });
    }
  }
}
