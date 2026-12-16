import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nmail_core/widgets/closes_menu_on_back.dart';

void main() {
  Widget menuPage() => Scaffold(
    body: MenuAnchor(
      menuChildren: [
        MenuItemButton(onPressed: () {}, child: const Text('Item')),
      ],
      builder: (context, menu, _) => ClosesMenuOnBack(
        child: TextButton(onPressed: menu.open, child: const Text('Open')),
      ),
    ),
  );

  Future<void> pushMenuPage(WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => Navigator.of(
              context,
            ).push(MaterialPageRoute<void>(builder: (_) => menuPage())),
            child: const Text('Push'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Push'));
    await tester.pumpAndSettle();
  }

  testWidgets('a back closes the open menu and stays on the page', (
    tester,
  ) async {
    await pushMenuPage(tester);
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    expect(find.text('Item'), findsOneWidget);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(find.text('Item'), findsNothing);
    expect(find.text('Open'), findsOneWidget);
  });

  testWidgets('a back with the menu closed leaves the page', (tester) async {
    await pushMenuPage(tester);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(find.text('Open'), findsNothing);
    expect(find.text('Push'), findsOneWidget);
  });
}
