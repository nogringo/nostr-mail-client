import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'illustration_shapes.dart';

class RelayNetworkPainter extends CustomPainter {
  RelayNetworkPainter({required this.progress, required this.colorScheme})
    : super(repaint: progress);

  static const size = Size(320, 200);

  static const _sender = Offset(30, 100);
  static const _recipient = Offset(290, 100);
  static const _relays = [Offset(160, 30), Offset(160, 100), Offset(160, 170)];

  static const _glowReach = 30.0;

  static const _fadeIn = Interval(0.0, 0.05);
  static const _outbound = Interval(0.06, 0.36, curve: Curves.easeInOut);
  static const _storedBadge = Interval(0.34, 0.40, curve: Curves.easeOutBack);
  static const _inbound = Interval(0.48, 0.78, curve: Curves.easeInOut);
  static const _deliveredBadge = Interval(
    0.76,
    0.82,
    curve: Curves.easeOutBack,
  );
  static const _fadeOut = Interval(0.90, 1.0);

  final Animation<double> progress;
  final ColorScheme colorScheme;

  @override
  void paint(Canvas canvas, Size size) {
    final shapes = IllustrationShapes(canvas, colorScheme);
    final t = progress.value;
    final outbound = _outbound.transform(t);
    final inbound = _inbound.transform(t);
    final opacity = 1 - _fadeOut.transform(t);
    final presence = math.min(_fadeIn.transform(t), opacity);

    final envelopes = [
      for (final relay in _relays)
        inbound > 0
            ? Offset.lerp(relay, _recipient, inbound)!
            : Offset.lerp(_sender, relay, outbound)!,
    ];
    double glowAt(Offset node) =>
        presence *
        envelopes
            .map((e) => (1 - (e - node).distance / _glowReach).clamp(0.0, 1.0))
            .reduce(math.max);

    for (final relay in _relays) {
      shapes.link(_sender, relay, progress: outbound, opacity: opacity);
      shapes.link(relay, _recipient, progress: inbound, opacity: opacity);
    }
    envelopes.forEach(shapes.envelope);

    shapes.avatar(_sender, glow: glowAt(_sender));
    for (final (i, relay) in _relays.indexed) {
      final (fill, onFill) = shapes.tint(i);
      shapes.server(
        relay,
        fill: fill,
        glyph: onFill.withValues(alpha: 0.6),
        glow: glowAt(relay),
        badge: _storedBadge.transform(t) * opacity,
      );
    }
    shapes.avatar(
      _recipient,
      glow: glowAt(_recipient),
      badge: _deliveredBadge.transform(t) * opacity,
    );
  }

  @override
  bool shouldRepaint(RelayNetworkPainter oldDelegate) =>
      oldDelegate.progress != progress ||
      oldDelegate.colorScheme != colorScheme;
}
