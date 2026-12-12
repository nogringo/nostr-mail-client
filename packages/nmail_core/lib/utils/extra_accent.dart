import 'package:flutter/material.dart';
import 'package:material_color_utilities/material_color_utilities.dart';

/// An accent apart from [ColorScheme.primary] and [ColorScheme.tertiary]
/// whatever the seed: the hue across the wheel from both, at the primary's
/// chroma and tone so it sits in the scheme like one of its own roles.
Color extraAccent(ColorScheme colors) {
  final primary = Hct.fromInt(colors.primary.toARGB32());
  final tertiary = Hct.fromInt(colors.tertiary.toARGB32());
  final between =
      primary.hue +
      MathUtils.rotationDirection(primary.hue, tertiary.hue) *
          MathUtils.differenceDegrees(primary.hue, tertiary.hue) /
          2;
  final hue = MathUtils.sanitizeDegreesDouble(between + 180);
  return Color(Hct.from(hue, primary.chroma, primary.tone).toInt());
}
