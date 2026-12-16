import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nmail_core/widgets/clears_selection_on_back.dart';
import 'package:nmail_core/widgets/closes_menu_on_back.dart';

void main() {
  late ValueNotifier<bool> selected;

  setUp(() => selected = ValueNotifier(true));
  tearDown(() => selected.dispose());

  Widget listPage() => ClearsSelectionOnBack(
    listenable: selected,
    hasSelection: () => selected.value,
    clearSelection: () => selected.value = false,
    child: Scaffold(
      body: MenuAnchor(
        menuChildren: [
          MenuItemButton(onPressed: () {}, child: const Text('Item')),
        ],
        builder: (context, menu, _) => ClosesMenuOnBack(
          child: TextButton(onPressed: menu.open, child: const Text('Open')),
        ),
      ),
    ),
  );

  Future<void> pushListPage(WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => Navigator.of(
              context,
            ).push(MaterialPageRoute<void>(builder: (_) => listPage())),
            child: const Text('Push'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Push'));
    await tester.pumpAndSettle();
  }

  Future<void> back(WidgetTester tester) async {
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
  }

  testWidgets('a back clears the selection and stays on the page', (
    tester,
  ) async {
    await pushListPage(tester);

    await back(tester);

    expect(selected.value, isFalse);
    expect(find.text('Open'), findsOneWidget);
  });

  testWidgets('a back closes an open menu before the selection', (
    tester,
  ) async {
    await pushListPage(tester);
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    await back(tester);

    expect(find.text('Item'), findsNothing);
    expect(selected.value, isTrue);

    await back(tester);

    expect(selected.value, isFalse);
    expect(find.text('Open'), findsOneWidget);
  });

  testWidgets('a back with no selection leaves the page', (tester) async {
    selected.value = false;
    await pushListPage(tester);

    await back(tester);

    expect(find.text('Push'), findsOneWidget);
    expect(find.text('Open'), findsNothing);
  });
}
