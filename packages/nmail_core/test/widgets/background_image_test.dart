import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nmail_core/widgets/background_image.dart';

void main() {
  // A 1x1 transparent PNG.
  final image = MemoryImage(
    base64Decode(
      'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAACklEQVR4nGMAAQAABQABDQottAAAAABJRU5ErkJggg==',
    ),
  );

  Future<void> pump(WidgetTester tester, Widget child) => tester.pumpWidget(
    Center(child: SizedBox(width: 240, height: 150, child: child)),
  );

  Image painted(WidgetTester tester) => tester.widget(find.byType(Image));

  testWidgets('covers the box unless tiled', (tester) async {
    await pump(tester, BackgroundImage(image: image));

    expect(painted(tester).fit, BoxFit.cover);
    expect(painted(tester).repeat, ImageRepeat.noRepeat);
  });

  testWidgets('a tile repeats at its own size from the top left', (
    tester,
  ) async {
    await pump(tester, BackgroundImage(image: image, tiled: true));

    expect(painted(tester).fit, BoxFit.none);
    expect(painted(tester).alignment, Alignment.topLeft);
    expect(painted(tester).repeat, ImageRepeat.repeat);
    expect(tester.getSize(find.byType(Image)), const Size(240, 150));
  });

  testWidgets('a miniature lays the tile out over a whole window', (
    tester,
  ) async {
    await pump(
      tester,
      BackgroundImage(image: image, tiled: true, miniature: true),
    );

    expect(tester.getSize(find.byType(Image)), const Size(1280, 800));
    expect(tester.getSize(find.byType(FittedBox)), const Size(240, 150));
  });
}
