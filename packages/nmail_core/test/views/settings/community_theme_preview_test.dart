import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nmail_core/views/settings/widgets/community_theme_preview.dart';
import 'package:nmail_core/widgets/background_image.dart';

void main() {
  // A 1x1 transparent PNG.
  final image = MemoryImage(
    base64Decode(
      'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAACklEQVR4nGMAAQAABQABDQottAAAAABJRU5ErkJggg==',
    ),
  );

  // The share dialog's layout: an alert dialog sizes its content from its
  // intrinsic width.
  for (final tiled in [false, true]) {
    testWidgets('lays out in an alert dialog, tiled: $tiled', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: AlertDialog(
            scrollable: true,
            content: SizedBox(
              width: 448,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AspectRatio(
                    aspectRatio: 16 / 10,
                    child: CommunityThemePreview(
                      colorScheme: ColorScheme.fromSeed(seedColor: Colors.cyan),
                      background: BackgroundImage(
                        image: image,
                        tiled: tiled,
                        miniature: true,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      expect(tester.takeException(), isNull);
      expect(
        tester.getSize(find.byType(CommunityThemePreview)),
        const Size(448, 280),
      );
    });
  }
}
