import 'dart:math' as math;
import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';

import 'illustration_shapes.dart';

class GiftWrapPainter extends CustomPainter {
  GiftWrapPainter({required this.progress, required this.colorScheme})
    : super(repaint: progress);

  static const size = Size(320, 200);

  static const _center = Offset(150, 120);
  static final _envelope = Rect.fromCenter(
    center: _center,
    width: 150,
    height: 92,
  );
  static final _wrap = Rect.fromCenter(
    center: _center,
    width: 176,
    height: 112,
  );
  static const _letterSize = Size(124, 84);
  static const _letterStartY = 92.0;
  static const _openFlapHeight = 40.0;
  static const _ribbonWidth = 14.0;
  static const _tagCenter = Offset(272, 104);
  static const _tagAngle = 0.25;

  static const _letterIn = Interval(0.0, 0.08);
  static const _envelopeIn = Interval(0.08, 0.16);
  static const _letterDrop = Interval(0.16, 0.30, curve: Curves.easeInOut);
  static const _flapClose = Interval(0.30, 0.38, curve: Curves.easeInOut);
  static const _sealIn = Interval(0.36, 0.42, curve: Curves.easeOutBack);
  static const _wrapClose = Interval(0.44, 0.60, curve: Curves.easeInOut);
  static const _tagIn = Interval(0.48, 0.54, curve: Curves.easeOutBack);
  static const _ribbon = Interval(0.60, 0.68, curve: Curves.easeOut);
  static const _bowIn = Interval(0.66, 0.72, curve: Curves.easeOutBack);
  static const _fadeOut = Interval(0.90, 1.0);

  final Animation<double> progress;
  final ColorScheme colorScheme;

  @override
  void paint(Canvas canvas, Size size) {
    final t = progress.value;
    _withOpacity(canvas, 1 - _fadeOut.transform(t), () {
      _paintSealedLetter(canvas, t);
      _paintWrap(canvas, t);
    });
  }

  void _paintSealedLetter(Canvas canvas, double t) {
    final e = _envelope;
    final body = RRect.fromRectAndRadius(e, const Radius.circular(6));
    final depth = e.height * 0.55;
    final apex = Offset(
      e.center.dx,
      lerpDouble(
        e.top - _openFlapHeight,
        e.top + depth,
        _flapClose.transform(t),
      )!,
    );
    final flapInFront = apex.dy > e.top;
    final envelopeOpacity = _envelopeIn.transform(t);
    final letterCenter = Offset(
      e.center.dx,
      lerpDouble(_letterStartY, e.center.dy + 2, _letterDrop.transform(t))!,
    );

    _withOpacity(canvas, envelopeOpacity, () {
      if (!flapInFront) _paintFlap(canvas, apex);
      canvas
        ..drawRRect(
          body,
          Paint()
            ..color = Color.lerp(
              colorScheme.primaryContainer,
              colorScheme.primary,
              0.25,
            )!,
        )
        ..drawRRect(body, _border);
    });

    _withOpacity(canvas, _letterIn.transform(t), () {
      _paintLetter(canvas, letterCenter);
    });

    _withOpacity(canvas, envelopeOpacity, () {
      final pocket = Path()
        ..moveTo(e.left, e.top)
        ..lineTo(e.center.dx, e.top + depth)
        ..lineTo(e.right, e.top)
        ..lineTo(e.right, e.bottom)
        ..lineTo(e.left, e.bottom)
        ..close();
      canvas
        ..save()
        ..clipRRect(body)
        ..drawPath(pocket, Paint()..color = colorScheme.primaryContainer)
        ..clipPath(pocket)
        ..drawRRect(body, _border)
        ..restore()
        ..drawPath(
          Path()
            ..moveTo(e.left, e.top)
            ..lineTo(e.center.dx, e.top + depth)
            ..lineTo(e.right, e.top),
          _border,
        );
      if (flapInFront) _paintFlap(canvas, apex);
    });

    IllustrationShapes(
      canvas,
      colorScheme,
    ).badge(apex, _sealIn.transform(t), icon: Icons.key_rounded, radius: 12);
  }

  void _paintFlap(Canvas canvas, Offset apex) {
    final e = _envelope;
    final flap = Path()
      ..moveTo(e.left, e.top)
      ..lineTo(apex.dx, apex.dy)
      ..lineTo(e.right, e.top)
      ..close();
    canvas
      ..drawPath(
        flap,
        Paint()
          ..color = Color.lerp(
            colorScheme.primaryContainer,
            colorScheme.primary,
            0.12,
          )!,
      )
      ..drawPath(flap, _border);
  }

  void _paintLetter(Canvas canvas, Offset center) {
    final rect = Rect.fromCenter(
      center: center,
      width: _letterSize.width,
      height: _letterSize.height,
    );
    final paper = RRect.fromRectAndRadius(rect, const Radius.circular(4));
    canvas
      ..drawRRect(paper, Paint()..color = colorScheme.surfaceContainerLowest)
      ..drawRRect(
        paper,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5
          ..color = colorScheme.outlineVariant,
      );

    final ink = Paint()
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round
      ..color = colorScheme.onSurfaceVariant.withValues(alpha: 0.35);
    final lineLength = rect.width - 28;
    for (final (i, fraction) in [0.45, 0.9, 0.8, 0.6].indexed) {
      final y = rect.top + 16 + i * 13;
      canvas.drawLine(
        Offset(rect.left + 14, y),
        Offset(rect.left + 14 + lineLength * fraction, y),
        ink,
      );
    }
  }

  void _paintWrap(Canvas canvas, double t) {
    final w = _wrap;
    final tag = _tagIn.transform(t);
    if (tag > 0) _paintTag(canvas, tag);

    final close = _wrapClose.transform(t);
    if (close == 0) return;
    final half = w.width / 2 * close;
    final box = RRect.fromRectAndRadius(w, const Radius.circular(8));
    final paper = Paint()..color = colorScheme.primary;
    final ribbon = Paint()..color = colorScheme.tertiaryContainer;
    final ribbonProgress = _ribbon.transform(t);

    canvas
      ..save()
      ..clipRRect(box)
      ..drawRect(Rect.fromLTRB(w.left, w.top, w.left + half, w.bottom), paper)
      ..drawRect(
        Rect.fromLTRB(w.right - half, w.top, w.right, w.bottom),
        paper,
      );
    if (ribbonProgress > 0) {
      canvas
        ..drawRect(
          Rect.fromLTRB(
            w.center.dx - _ribbonWidth / 2,
            w.top,
            w.center.dx + _ribbonWidth / 2,
            w.top + w.height * ribbonProgress,
          ),
          ribbon,
        )
        ..drawRect(
          Rect.fromLTRB(
            w.left,
            w.center.dy - _ribbonWidth / 2,
            w.left + w.width * ribbonProgress,
            w.center.dy + _ribbonWidth / 2,
          ),
          ribbon,
        );
    }
    canvas.restore();

    _paintBow(canvas, _bowIn.transform(t));
  }

  void _paintBow(Canvas canvas, double scale) {
    if (scale <= 0) return;
    final knot = Offset(_wrap.center.dx, _wrap.top);
    final fill = Paint()..color = colorScheme.tertiaryContainer;
    final edge = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..color = colorScheme.tertiary.withValues(alpha: 0.6);

    canvas
      ..save()
      ..translate(knot.dx, knot.dy)
      ..scale(scale);
    for (final side in [-1.0, 1.0]) {
      final loop = Rect.fromCenter(
        center: Offset(11 * side, -8),
        width: 22,
        height: 14,
      );
      canvas
        ..drawOval(loop, fill)
        ..drawOval(loop, edge);
    }
    canvas
      ..drawCircle(const Offset(0, -4), 5, fill)
      ..drawCircle(const Offset(0, -4), 5, edge)
      ..restore();
  }

  void _paintTag(Canvas canvas, double scale) {
    final hole =
        _tagCenter +
        Offset(
          -14 * math.cos(_tagAngle) * scale,
          -14 * math.sin(_tagAngle) * scale,
        );
    canvas.drawLine(
      Offset(_wrap.right - 6, _wrap.top + 16),
      hole,
      Paint()
        ..strokeWidth = 1.5
        ..color = colorScheme.outline,
    );

    canvas
      ..save()
      ..translate(_tagCenter.dx, _tagCenter.dy)
      ..rotate(_tagAngle)
      ..scale(scale);
    final label = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset.zero, width: 40, height: 28),
      const Radius.circular(5),
    );
    canvas
      ..drawRRect(label, Paint()..color = colorScheme.surfaceContainerLowest)
      ..drawRRect(
        label,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5
          ..color = colorScheme.outline,
      )
      ..drawCircle(
        const Offset(-14, 0),
        2.5,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5
          ..color = colorScheme.outline,
      );
    IllustrationShapes(canvas, colorScheme).icon(
      Icons.person_rounded,
      const Offset(4, 0),
      20,
      colorScheme.onSurfaceVariant,
    );
    canvas.restore();
  }

  void _withOpacity(Canvas canvas, double opacity, VoidCallback draw) {
    if (opacity <= 0) return;
    if (opacity >= 1) {
      draw();
      return;
    }
    canvas.saveLayer(
      null,
      Paint()..color = Colors.black.withValues(alpha: opacity),
    );
    draw();
    canvas.restore();
  }

  Paint get _border => Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = 1.5
    ..strokeJoin = StrokeJoin.round
    ..color = colorScheme.primary.withValues(alpha: 0.5);

  @override
  bool shouldRepaint(GiftWrapPainter oldDelegate) =>
      oldDelegate.progress != progress ||
      oldDelegate.colorScheme != colorScheme;
}
