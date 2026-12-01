import 'dart:math' as math;
import 'dart:ui' show PathMetric, lerpDouble;

import 'package:flutter/material.dart';

import 'illustration_shapes.dart';

class RoadmapPainter extends CustomPainter {
  RoadmapPainter({required this.progress, required this.colorScheme})
    : super(repaint: progress);

  static const size = Size(320, 200);

  static const _milestones = [0.0, 0.26, 0.5, 0.74];
  static const _milestoneRadius = 8.0;
  static const _pinRadius = 18.0;
  static const _dash = 10.0;
  static const _gap = 8.0;
  static const _dashCyclesPerLoop = 6;

  static const _fadeIn = Interval(0.0, 0.08);
  static const _advance = Interval(0.15, 0.55, curve: Curves.easeInOut);
  static const _reached = Interval(0.52, 0.60, curve: Curves.easeOutBack);
  static const _fadeOut = Interval(0.90, 1.0);

  final Animation<double> progress;
  final ColorScheme colorScheme;

  @override
  void paint(Canvas canvas, Size size) {
    final shapes = IllustrationShapes(canvas, colorScheme);
    final road =
        (Path()
              ..moveTo(30, 170)
              ..cubicTo(124, 174, 170, 62, 284, 54))
            .computeMetrics()
            .first;
    Offset at(double fraction) =>
        road.getTangentForOffset(road.length * fraction)!.position;

    final t = progress.value;
    final presence = math.min(_fadeIn.transform(t), 1 - _fadeOut.transform(t));
    final pin = lerpDouble(
      _milestones[0],
      _milestones[1],
      _advance.transform(t),
    )!;

    _paintDashes(canvas, road, t);
    canvas.drawPath(
      road.extractPath(0, road.length * pin),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5
        ..strokeCap = StrokeCap.round
        ..color = colorScheme.primary.withValues(alpha: presence),
    );

    for (final (i, fraction) in _milestones.indexed) {
      final reached = switch (i) {
        0 => presence,
        1 => _reached.transform(t) * presence,
        _ => 0.0,
      };
      _paintMilestone(canvas, at(fraction), i, reached);
    }

    shapes.icon(
      Icons.flag_rounded,
      at(1) + const Offset(9, -15),
      34,
      colorScheme.outline,
    );

    _paintPin(canvas, shapes, at(pin), presence);
  }

  void _paintDashes(Canvas canvas, PathMetric road, double t) {
    final period = _dash + _gap;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round
      ..color = colorScheme.outlineVariant;
    var start = (t * _dashCyclesPerLoop % 1) * period - period;
    while (start < road.length) {
      canvas.drawPath(
        road.extractPath(math.max(start, 0), math.max(start + _dash, 0)),
        paint,
      );
      start += period;
    }
  }

  void _paintMilestone(
    Canvas canvas,
    Offset center,
    int index,
    double reached,
  ) {
    final distanceFade = 1 - 0.2 * math.max(index - 1, 0);
    canvas
      ..drawCircle(
        center,
        _milestoneRadius + 2,
        Paint()..color = colorScheme.surface,
      )
      ..drawCircle(
        center,
        _milestoneRadius,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.5
          ..color = colorScheme.outline.withValues(alpha: 0.6 * distanceFade),
      );
    if (reached > 0) {
      canvas.drawCircle(
        center,
        _milestoneRadius * reached,
        Paint()..color = colorScheme.primary,
      );
    }
  }

  void _paintPin(
    Canvas canvas,
    IllustrationShapes shapes,
    Offset tip,
    double opacity,
  ) {
    if (opacity <= 0) return;
    final head = tip - const Offset(0, _pinRadius + 14);
    final fill = Paint()
      ..color = colorScheme.primary.withValues(alpha: opacity);
    canvas
      ..drawPath(
        Path()
          ..moveTo(head.dx - _pinRadius * 0.6, head.dy + _pinRadius * 0.8)
          ..lineTo(tip.dx, tip.dy - 3)
          ..lineTo(head.dx + _pinRadius * 0.6, head.dy + _pinRadius * 0.8)
          ..close(),
        fill,
      )
      ..drawCircle(head, _pinRadius, fill);
    shapes.icon(
      Icons.person_rounded,
      head,
      _pinRadius * 1.4,
      colorScheme.onPrimary.withValues(alpha: opacity),
    );
  }

  @override
  bool shouldRepaint(RoadmapPainter oldDelegate) =>
      oldDelegate.progress != progress ||
      oldDelegate.colorScheme != colorScheme;
}
