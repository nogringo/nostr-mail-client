import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:nmail_core/widgets/clears_selection_on_back.dart';
import 'package:nmail_core/widgets/closes_drawer_on_back.dart';

void main() {
  late ValueNotifier<bool> selected;
  late GlobalKey<ScaffoldState> shell;
  late GlobalKey<ScaffoldState> page;
  bool? frameworkHandlesBack;

  setUp(() {
    selected = ValueNotifier(false);
    shell = GlobalKey();
    page = GlobalKey();
    frameworkHandlesBack = null;
  });
  tearDown(() => selected.dispose());

  // As in Nmail on a phone: the shell and its page each have a drawer, and the
  // shell's lives on the root navigator.
  Future<void> pumpApp(WidgetTester tester) async {
    final router = GoRouter(
      initialLocation: '/list',
      routes: [
        ShellRoute(
          builder: (_, _, child) => Scaffold(
            key: shell,
            drawer: const ClosesDrawerOnBack(
              child: Drawer(child: Text('Shell drawer')),
            ),
            body: child,
          ),
          routes: [
            GoRoute(
              path: '/list',
              builder: (_, _) => ClearsSelectionOnBack(
                listenable: selected,
                hasSelection: () => selected.value,
                clearSelection: () => selected.value = false,
                child: Scaffold(
                  key: page,
                  drawer: const ClosesDrawerOnBack(
                    child: Drawer(child: Text('Page drawer')),
                  ),
                  body: const Text('List'),
                ),
              ),
            ),
          ],
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      MaterialApp.router(
        routerConfig: router,
        onNavigationNotification: (notification) {
          frameworkHandlesBack = notification.canHandlePop;
          return true;
        },
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> back(WidgetTester tester) async {
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
  }

  testWidgets('on the first page, the open drawer takes the back', (
    tester,
  ) async {
    await pumpApp(tester);
    page.currentState!.openDrawer();
    await tester.pumpAndSettle();

    expect(frameworkHandlesBack, isTrue);

    await back(tester);

    expect(find.text('Page drawer'), findsNothing);
    expect(find.text('List'), findsOneWidget);
    expect(frameworkHandlesBack, isFalse);
  });

  testWidgets('the shell drawer closes before the selection of the page', (
    tester,
  ) async {
    selected.value = true;
    await pumpApp(tester);
    shell.currentState!.openDrawer();
    await tester.pumpAndSettle();

    await back(tester);

    expect(find.text('Shell drawer'), findsNothing);
    expect(selected.value, isTrue);

    await back(tester);

    expect(selected.value, isFalse);
    expect(find.text('List'), findsOneWidget);
  });
}
