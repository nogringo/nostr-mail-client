import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:nmail_core/app/routes/shell_back_observer.dart';
import 'package:nmail_core/widgets/clears_selection_on_back.dart';

void main() {
  testWidgets(
    'a dialog on the root navigator leaves the back to the page',
    (tester) => _dialogLeavesBackToPage(tester, nested: false),
  );

  testWidgets(
    'a dialog on the root navigator leaves the back to the page of a nested '
    'shell',
    (tester) => _dialogLeavesBackToPage(tester, nested: true),
  );
}

Future<void> _dialogLeavesBackToPage(
  WidgetTester tester, {
  required bool nested,
}) async {
  bool? frameworkHandlesBack;
  tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
    SystemChannels.platform,
    (call) async {
      if (call.method == 'SystemNavigator.setFrameworkHandlesBack') {
        frameworkHandlesBack = call.arguments as bool;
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
  tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);

  final selected = ValueNotifier(true);
  addTearDown(selected.dispose);
  final observer = ShellBackObserver();
  final list = GoRoute(
    path: '/list',
    builder: (_, _) => ClearsSelectionOnBack(
      listenable: selected,
      hasSelection: () => selected.value,
      clearSelection: () => selected.value = false,
      child: Scaffold(
        body: Builder(
          builder: (context) => TextButton(
            onPressed: () => showDialog<void>(
              context: context,
              builder: (_) => const AlertDialog(content: Text('Dialog')),
            ),
            child: const Text('List'),
          ),
        ),
      ),
    ),
  );
  final router = GoRouter(
    initialLocation: '/list',
    routes: [
      ShellRoute(
        observers: [observer],
        builder: (_, _, child) => child,
        routes: [
          if (nested)
            ShellRoute(
              observers: [observer.nested()],
              builder: (_, _, child) => child,
              routes: [list],
            )
          else
            list,
        ],
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    MaterialApp.router(
      routerConfig: router,
      onNavigationNotification: observer.onNavigationNotification,
    ),
  );
  await tester.pumpAndSettle();
  expect(frameworkHandlesBack, isTrue);

  await tester.tap(find.text('List'));
  await tester.pumpAndSettle();
  await tester.tapAt(const Offset(5, 5));
  await tester.pumpAndSettle();

  expect(find.text('Dialog'), findsNothing);
  expect(frameworkHandlesBack, isTrue);

  await tester.binding.handlePopRoute();
  await tester.pumpAndSettle();

  expect(selected.value, isFalse);
  expect(find.text('List'), findsOneWidget);
  expect(frameworkHandlesBack, isFalse);
}
