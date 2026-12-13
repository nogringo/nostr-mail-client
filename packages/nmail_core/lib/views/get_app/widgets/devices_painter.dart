import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../onboarding/widgets/illustration_shapes.dart';
import '../get_app_device.dart';

/// Every device holds the same key and reads the account's relays, so the
/// same mail reaches each one; the device being downloaded stands out. The logos are drawn over the tiles by
/// DevicesIllustration, since an SVG cannot be painted here synchronously.
class DevicesPainter extends CustomPainter {
  DevicesPainter({
    required this.loop,
    required this.selection,
    required this.selected,
    required this.previous,
    required this.colorScheme,
  }) : super(repaint: Listenable.merge([loop, selection]));

  static const size = Size(320, 150);

  /// The envelopes halfway, which tells the story without motion.
  static const stillFrame = 0.26;

  /// The account's relays, framed together: every device reads all of them.
  static const _relayGroup = Offset(160, 120);
  static const _relays = [Offset(124, 120), Offset(160, 120), Offset(196, 120)];
  static const _relaySize = 28.0;
  static const _centers = [
    Offset(40, 52),
    Offset(120, 32),
    Offset(200, 32),
    Offset(280, 52),
  ];

  static const _travel = Interval(0.06, 0.46, curve: Curves.easeInOutCubic);
  static const _pulseIn = Interval(0.44, 0.5, curve: Curves.easeOut);
  static const _pulseOut = Interval(0.5, 0.72, curve: Curves.easeIn);
  static const _fade = Interval(0.84, 1, curve: Curves.easeIn);

  final Animation<double> loop;
  final Animation<double> selection;
  final GetAppDevice selected;
  final GetAppDevice previous;
  final ColorScheme colorScheme;

  static Offset centerOf(GetAppDevice device) => _centers[device.index];

  static double tileSize(double emphasis) => 42 + 6 * emphasis;

  /// 1 for the selected device, 0 for the others, in between while the
  /// selection moves from [previous] to [selected].
  static double emphasisOf(
    GetAppDevice device, {
    required GetAppDevice selected,
    required GetAppDevice previous,
    required double selection,
  }) {
    final t = Curves.easeInOut.transform(selection);
    if (device == selected) return t;
    if (device == previous) return 1 - t;
    return 0;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final shapes = IllustrationShapes(canvas, colorScheme);
    final travel = _travel.transform(loop.value);
    final shown = 1 - _fade.transform(loop.value);
    final pulse =
        _pulseIn.transform(loop.value) - _pulseOut.transform(loop.value);

    for (final device in GetAppDevice.values) {
      shapes.link(
        _relayGroup,
        centerOf(device),
        progress: travel,
        opacity: shown,
      );
    }

    // Drawn before the relays and the tiles, so each envelope leaves the one
    // and slips into the other.
    if (travel > 0 && travel < 1) {
      for (final device in GetAppDevice.values) {
        shapes.envelope(Offset.lerp(_relayGroup, centerOf(device), travel)!);
      }
    }

    final frame = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: _relayGroup,
        width: _relays.last.dx - _relays.first.dx + _relaySize + 16,
        height: _relaySize + 16,
      ),
      const Radius.circular(16),
    );
    canvas
      // Lighter than the dialog and the sheet behind it, in both brightnesses.
      ..drawRRect(frame, Paint()..color = colorScheme.surfaceBright)
      ..drawRRect(
        frame,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5
          ..color = colorScheme.outlineVariant,
      );
    for (final (i, relay) in _relays.indexed) {
      final (fill, onFill) = shapes.tint(i);
      shapes.server(
        relay,
        size: _relaySize,
        fill: fill,
        glyph: onFill.withValues(alpha: 0.6),
      );
    }

    for (final device in GetAppDevice.values) {
      final emphasis = emphasisOf(
        device,
        selected: selected,
        previous: previous,
        selection: selection.value,
      );
      final tile = shapes.tile(
        centerOf(device),
        size: tileSize(emphasis),
        fill: Color.lerp(
          colorScheme.surfaceContainerHighest,
          colorScheme.primaryContainer,
          emphasis,
        )!,
        border: Color.lerp(
          colorScheme.outlineVariant,
          colorScheme.primary.withValues(alpha: 0.6),
          emphasis,
        )!,
        glow: math.max(emphasis, pulse * 0.4),
      );
      shapes.badge(
        tile.outerRect.topRight,
        1,
        icon: Icons.key_rounded,
        radius: 8,
      );
    }
  }

  @override
  bool shouldRepaint(DevicesPainter oldDelegate) =>
      oldDelegate.loop != loop ||
      oldDelegate.selection != selection ||
      oldDelegate.selected != selected ||
      oldDelegate.previous != previous ||
      oldDelegate.colorScheme != colorScheme;
}
