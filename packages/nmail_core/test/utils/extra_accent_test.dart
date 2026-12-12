import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_color_utilities/material_color_utilities.dart';
import 'package:nmail_core/utils/extra_accent.dart';

Hct _hct(Color color) => Hct.fromInt(color.toARGB32());

void main() {
  test('extraAccent stands apart from the primary and tertiary hues', () {
    for (final seed in [
      Colors.blue,
      Colors.orange,
      Colors.green,
      Colors.pink,
    ]) {
      for (final variant in DynamicSchemeVariant.values) {
        if (variant == DynamicSchemeVariant.monochrome) continue;
        for (final brightness in Brightness.values) {
          final colors = ColorScheme.fromSeed(
            seedColor: seed,
            brightness: brightness,
            dynamicSchemeVariant: variant,
          );
          final accent = _hct(extraAccent(colors));
          final reason = '$seed $variant $brightness';

          for (final role in [colors.primary, colors.tertiary]) {
            expect(
              MathUtils.differenceDegrees(accent.hue, _hct(role).hue),
              greaterThan(60),
              reason: reason,
            );
          }
          expect(
            accent.tone,
            closeTo(_hct(colors.primary).tone, 1),
            reason: reason,
          );
        }
      }
    }
  });
}
