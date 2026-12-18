import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:nmail_core/views/inbox/widgets/reveals_open_row.dart';

const _rowHeight = 100.0;
const _viewportHeight = 300.0;

Future<void> _pumpList(WidgetTester tester, {int? open}) => tester.pumpWidget(
  Directionality(
    textDirection: TextDirection.ltr,
    child: Align(
      alignment: Alignment.topLeft,
      child: SizedBox(
        height: _viewportHeight,
        child: ListView.builder(
          itemCount: 20,
          itemBuilder: (_, index) => RevealsOpenRow(
            key: ValueKey(index),
            isOpen: index == open,
            child: SizedBox(height: _rowHeight, child: Text('Row $index')),
          ),
        ),
      ),
    ),
  ),
);

double _offset(WidgetTester tester) =>
    tester.state<ScrollableState>(find.byType(Scrollable)).position.pixels;

void main() {
  testWidgets('a row opened below the edge scrolls up to it', (tester) async {
    await _pumpList(tester);
    await _pumpList(tester, open: 3);
    await tester.pump();

    expect(_offset(tester), 4 * _rowHeight - _viewportHeight);
  });

  testWidgets('a row opened above the edge scrolls down to it', (tester) async {
    await _pumpList(tester);
    tester.state<ScrollableState>(find.byType(Scrollable)).position.jumpTo(250);
    await tester.pump();
    await _pumpList(tester, open: 1);
    await tester.pump();

    expect(_offset(tester), _rowHeight);
  });

  testWidgets('a row opened in view leaves the list where it is', (
    tester,
  ) async {
    await _pumpList(tester);
    tester.state<ScrollableState>(find.byType(Scrollable)).position.jumpTo(50);
    await tester.pump();
    await _pumpList(tester, open: 1);
    await tester.pump();

    expect(_offset(tester), 50);
  });

  // Scrolling back to the open row must not snap the list onto it.
  testWidgets('a row built already open leaves the list where it is', (
    tester,
  ) async {
    await _pumpList(tester, open: 12);
    tester
        .state<ScrollableState>(find.byType(Scrollable))
        .position
        .jumpTo(1250);
    await tester.pump();
    await tester.pump();

    expect(find.text('Row 12'), findsOneWidget);
    expect(_offset(tester), 1250);
  });
}
