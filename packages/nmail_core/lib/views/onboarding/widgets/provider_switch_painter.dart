import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'illustration_shapes.dart';

class ProviderSwitchPainter extends CustomPainter {
  ProviderSwitchPainter({required this.progress, required this.colorScheme})
    : super(repaint: progress);

  static const size = Size(320, 200);

  static const _user = Offset(160, 100);
  static const _avatarRadius = 30.0;
  static const _relays = [Offset(36, 36), Offset(36, 100), Offset(36, 164)];
  static const _bridges = [Offset(284, 36), Offset(284, 100), Offset(284, 164)];

  static const _initiallyConnected = {0, 1, 3};

  /// (from, to) indices into relays followed by bridges.
  static const _switches = [(0, 2), (3, 4), (1, 0), (4, 5), (2, 1), (5, 3)];

  static const _connect = Interval(0.15, 0.45, curve: Curves.easeInOut);
  static const _disconnect = Interval(0.55, 0.85, curve: Curves.easeInOut);

  final Animation<double> progress;
  final ColorScheme colorScheme;

  @override
  void paint(Canvas canvas, Size size) {
    final shapes = IllustrationShapes(canvas, colorScheme);
    final providers = [..._relays, ..._bridges];

    final scaled = progress.value * _switches.length;
    final step = scaled.floor() % _switches.length;
    final t = scaled - scaled.floor();

    final connected = {..._initiallyConnected};
    for (final (from, to) in _switches.take(step)) {
      connected
        ..remove(from)
        ..add(to);
    }
    final (from, to) = _switches[step];
    double linkTo(int provider) {
      if (provider == to) return _connect.transform(t);
      if (provider == from) return 1 - _disconnect.transform(t);
      return connected.contains(provider) ? 1 : 0;
    }

    for (final (i, provider) in providers.indexed) {
      shapes.link(_user, provider, progress: linkTo(i));
    }

    for (final (i, provider) in providers.indexed) {
      final lit = ((linkTo(i) - 0.7) / 0.3).clamp(0.0, 1.0);
      final (fill, onFill) = shapes.tint(i);
      final tileFill = Color.lerp(
        colorScheme.surfaceContainerHighest,
        fill,
        lit,
      )!;
      final glyph = Color.lerp(
        colorScheme.onSurfaceVariant.withValues(alpha: 0.4),
        onFill.withValues(alpha: 0.6),
        lit,
      )!;
      final border = Color.lerp(
        colorScheme.outlineVariant,
        colorScheme.primary.withValues(alpha: 0.5),
        lit,
      )!;

      if (i < _relays.length) {
        shapes.server(provider, fill: tileFill, glyph: glyph, border: border);
      } else {
        shapes.bridge(provider, fill: tileFill, glyph: glyph, border: border);
      }
    }

    shapes.avatar(_user, radius: _avatarRadius);
    shapes.badge(
      _user + const Offset(1, 1) * (_avatarRadius * math.sqrt1_2),
      1,
      icon: Icons.key_rounded,
      radius: 11,
    );
  }

  @override
  bool shouldRepaint(ProviderSwitchPainter oldDelegate) =>
      oldDelegate.progress != progress ||
      oldDelegate.colorScheme != colorScheme;
}
