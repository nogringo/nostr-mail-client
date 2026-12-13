import 'dart:math' as math;

import 'package:flutter/material.dart';

class IllustrationShapes {
  const IllustrationShapes(this.canvas, this.colorScheme);

  final Canvas canvas;
  final ColorScheme colorScheme;

  static const _envelopeSize = Size(22, 16);

  Paint get _outline => Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = 1.5
    ..color = colorScheme.primary.withValues(alpha: 0.5);

  (Color, Color) tint(int index) => switch (index % 3) {
    0 => (colorScheme.primaryContainer, colorScheme.onPrimaryContainer),
    1 => (colorScheme.secondaryContainer, colorScheme.onSecondaryContainer),
    _ => (colorScheme.tertiaryContainer, colorScheme.onTertiaryContainer),
  };

  void link(Offset from, Offset to, {double progress = 0, double opacity = 1}) {
    canvas.drawLine(
      from,
      to,
      Paint()
        ..color = colorScheme.outlineVariant
        ..strokeWidth = 2,
    );
    if (progress == 0 || opacity == 0) return;
    canvas.drawLine(
      from,
      Offset.lerp(from, to, progress)!,
      Paint()
        ..color = colorScheme.primary.withValues(alpha: 0.6 * opacity)
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round,
    );
  }

  void avatar(
    Offset center, {
    double radius = 22,
    double glow = 0,
    double badge = 0,
  }) {
    final shape = RRect.fromRectAndRadius(
      Rect.fromCircle(center: center, radius: radius),
      Radius.circular(radius),
    );
    _glow(shape, glow);
    canvas.drawRRect(shape, Paint()..color = colorScheme.primaryContainer);
    canvas.drawRRect(shape, _outline);
    icon(
      Icons.person_rounded,
      center,
      radius * 1.36,
      colorScheme.onPrimaryContainer,
    );
    this.badge(center + const Offset(1, -1) * (radius * math.sqrt1_2), badge);
  }

  void server(
    Offset center, {
    required Color fill,
    required Color glyph,
    Color? border,
    double size = 32,
    double glow = 0,
    double badge = 0,
  }) {
    final shape = _tile(center, size, fill, border, glow);
    final slot = Paint()
      ..strokeWidth = size * 3 / 32
      ..strokeCap = StrokeCap.round
      ..color = glyph;
    for (final dy in [-size * 5 / 32, size * 5 / 32]) {
      canvas.drawLine(
        center + Offset(-size / 4, dy),
        center + Offset(size / 4, dy),
        slot,
      );
    }
    this.badge(shape.outerRect.topRight, badge);
  }

  void bridge(
    Offset center, {
    required Color fill,
    required Color glyph,
    Color? border,
    double size = 32,
  }) {
    _tile(center, size, fill, border, 0);
    icon(Icons.alternate_email_rounded, center, size * 0.6, glyph);
  }

  /// An empty tile, returned for a badge on its corner.
  RRect tile(
    Offset center, {
    required Color fill,
    Color? border,
    double size = 32,
    double glow = 0,
  }) => _tile(center, size, fill, border, glow);

  void badge(Offset center, double scale, {IconData? icon, double radius = 5}) {
    if (scale <= 0) return;
    canvas.drawCircle(
      center,
      (radius + 2) * scale,
      Paint()..color = colorScheme.surface,
    );
    canvas.drawCircle(
      center,
      radius * scale,
      Paint()..color = colorScheme.primary,
    );
    if (icon != null) {
      this.icon(icon, center, radius * 1.3 * scale, colorScheme.onPrimary);
    }
  }

  void envelope(Offset center) {
    final rect = Rect.fromCenter(
      center: center,
      width: _envelopeSize.width,
      height: _envelopeSize.height,
    );
    final body = RRect.fromRectAndRadius(rect, const Radius.circular(3));

    canvas.drawRRect(body.inflate(2.5), Paint()..color = colorScheme.surface);
    canvas.drawRRect(body, Paint()..color = colorScheme.primary);
    canvas.drawPath(
      Path()
        ..moveTo(rect.left + 3, rect.top + 3)
        ..lineTo(rect.center.dx, rect.top + rect.height * 0.55)
        ..lineTo(rect.right - 3, rect.top + 3),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.75
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..color = colorScheme.onPrimary,
    );
  }

  void icon(IconData icon, Offset center, double size, Color color) {
    final painter = TextPainter(
      text: TextSpan(
        text: String.fromCharCode(icon.codePoint),
        style: TextStyle(
          fontFamily: icon.fontFamily,
          package: icon.fontPackage,
          fontSize: size,
          height: 1,
          color: color,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    painter.paint(
      canvas,
      center - Offset(painter.width / 2, painter.height / 2),
    );
    painter.dispose();
  }

  RRect _tile(
    Offset center,
    double size,
    Color fill,
    Color? border,
    double glow,
  ) {
    final shape = RRect.fromRectAndRadius(
      Rect.fromCenter(center: center, width: size, height: size),
      Radius.circular(size / 4),
    );
    _glow(shape, glow);
    canvas.drawRRect(shape, Paint()..color = fill);
    final outline = _outline;
    if (border != null) outline.color = border;
    canvas.drawRRect(shape, outline);
    return shape;
  }

  void _glow(RRect shape, double glow) {
    if (glow <= 0) return;
    canvas.drawRRect(
      shape.inflate(7 * glow),
      Paint()..color = colorScheme.primary.withValues(alpha: 0.15 * glow),
    );
  }
}
