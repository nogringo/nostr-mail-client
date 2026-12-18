import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nmail_core/widgets/overflow_tooltip_text.dart';

void main() {
  Future<void> pump(
    WidgetTester tester,
    String text, {
    required double width,
  }) => tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: Center(
          child: SizedBox(
            width: width,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [Flexible(child: OverflowTooltipText(text))],
            ),
          ),
        ),
      ),
    ),
  );

  testWidgets('a name that fits has no tooltip', (tester) async {
    await pump(tester, 'anon_mgpnmq5c', width: 400);

    expect(find.text('anon_mgpnmq5c'), findsOneWidget);
    expect(find.byType(Tooltip), findsNothing);
  });

  testWidgets('a name cut short gives the whole of it in a tooltip', (
    tester,
  ) async {
    const names = 'anon_mgpnmq5c, anon_x7k2p9wq, anon_h4t8v1zd';
    await pump(tester, names, width: 120);

    expect(tester.widget<Tooltip>(find.byType(Tooltip)).message, names);
  });

  testWidgets('follows the width it is given', (tester) async {
    const name = 'anon_mgpnmq5c';
    await pump(tester, name, width: 60);
    expect(find.byType(Tooltip), findsOneWidget);

    await pump(tester, name, width: 400);
    expect(find.byType(Tooltip), findsNothing);
  });
}
