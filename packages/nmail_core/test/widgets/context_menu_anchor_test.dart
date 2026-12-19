import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nmail_core/widgets/context_menu_anchor.dart';

const _rowHeight = 80.0;

void main() {
  Future<void> pumpRow(WidgetTester tester, {required double top}) {
    return tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Stack(
            children: [
              Positioned(
                top: top,
                child: ContextMenuAnchor(
                  menuChildren: [
                    for (var i = 0; i < 8; i++)
                      MenuItemButton(onPressed: () {}, child: Text('Item $i')),
                  ],
                  child: const ColoredBox(
                    color: Colors.white,
                    child: SizedBox(width: 380, height: _rowHeight),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Rect menuRect(WidgetTester tester) => tester.getRect(
    find
        .ancestor(
          of: find.byType(MenuItemButton).first,
          matching: find.byType(Material),
        )
        .first,
  );

  for (final dy in [10.0, _rowHeight / 2, _rowHeight - 10]) {
    testWidgets('the menu opens down from a right-click $dy px into the row', (
      tester,
    ) async {
      await pumpRow(tester, top: 50);

      final pointer = Offset(200, 50 + dy);
      await tester.tapAt(pointer, buttons: kSecondaryButton);
      await tester.pumpAndSettle();

      expect(menuRect(tester).topLeft, pointer);
    });

    testWidgets('near the bottom of the window, it opens up from a right-click '
        '$dy px into the row', (tester) async {
      await pumpRow(tester, top: 500);

      final pointer = Offset(200, 500 + dy);
      await tester.tapAt(pointer, buttons: kSecondaryButton);
      await tester.pumpAndSettle();

      expect(menuRect(tester).bottomLeft, pointer);
    });
  }

  testWidgets('near the bottom of the window, it opens up from a long-press', (
    tester,
  ) async {
    await pumpRow(tester, top: 500);

    const pointer = Offset(200, 540);
    await tester.longPressAt(pointer);
    await tester.pumpAndSettle();

    expect(menuRect(tester).bottomLeft, pointer);
  });
}
