import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// The iOS status bar of a store screenshot: the iPhone one around the Dynamic
/// Island, or the iPad one with the date next to the time.
class IosStatusBar extends StatelessWidget {
  final double height;
  final Color color;
  final bool tablet;
  final DateTime date;

  const IosStatusBar({
    super.key,
    required this.height,
    required this.color,
    required this.tablet,
    required this.date,
  });

  static const _islandTop = 11.0;
  static const _islandWidth = 126.0;
  static const _islandHeight = 37.0;
  static const _weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  static const _months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', //
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];

  @override
  Widget build(BuildContext context) {
    final text = TextStyle(
      fontFamily: 'CupertinoSystemText',
      fontSize: tablet ? 13 : 17,
      fontWeight: FontWeight.w600,
      color: color,
      height: 1,
    );
    final time = Text(
      tablet
          ? '9:41  ${_weekdays[date.weekday - 1]} ${_months[date.month - 1]} ${date.day}'
          : '9:41',
      style: text,
    );
    final icons = Row(
      mainAxisSize: MainAxisSize.min,
      spacing: tablet ? 6 : 7,
      children: [
        if (!tablet)
          CustomPaint(size: const Size(18, 12), painter: _Signal(color)),
        CustomPaint(size: const Size(17, 12), painter: _Wifi(color)),
        CustomPaint(size: const Size(27, 13), painter: _Battery(color)),
      ],
    );

    return Directionality(
      textDirection: TextDirection.ltr,
      child: SizedBox(
        height: height,
        child: tablet
            ? Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [time, icons],
                ),
              )
            : Stack(
                children: [
                  // The Dynamic Island stays black in dark mode too.
                  const Positioned(
                    top: _islandTop,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: Color(0xFF000000),
                          borderRadius: BorderRadius.all(
                            Radius.circular(_islandHeight / 2),
                          ),
                        ),
                        child: SizedBox(
                          width: _islandWidth,
                          height: _islandHeight,
                        ),
                      ),
                    ),
                  ),
                  // Each group sits centred in the "ear" beside the island, on
                  // the island's midline.
                  Padding(
                    padding: EdgeInsets.only(
                      bottom: height - 2 * _islandTop - _islandHeight,
                    ),
                    child: Row(
                      children: [
                        Expanded(child: Center(child: time)),
                        const SizedBox(width: _islandWidth),
                        Expanded(child: Center(child: icons)),
                      ],
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

class _Signal extends CustomPainter {
  final Color color;

  _Signal(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    const bars = 4;
    const gap = 1.7;
    final width = (size.width - gap * (bars - 1)) / bars;
    for (var i = 0; i < bars; i++) {
      final height = size.height * (i + 1) / bars;
      final left = i * (width + gap);
      canvas.drawRRect(
        RRect.fromLTRBR(
          left,
          size.height - height,
          left + width,
          size.height,
          const Radius.circular(1),
        ),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_Signal old) => old.color != color;
}

class _Wifi extends CustomPainter {
  final Color color;

  _Wifi(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height);
    const sweep = math.pi / 2;
    const start = -math.pi / 2 - sweep / 2;
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round;
    for (final radius in [size.height - 1.4, size.height * 0.58]) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        start,
        sweep,
        false,
        stroke,
      );
    }
    final dot = Path()
      ..moveTo(center.dx, center.dy)
      ..arcTo(
        Rect.fromCircle(center: center, radius: size.height * 0.3),
        start,
        sweep,
        false,
      )
      ..close();
    canvas.drawPath(
      dot,
      Paint()
        ..color = color
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(_Wifi old) => old.color != color;
}

class _Battery extends CustomPainter {
  final Color color;

  _Battery(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    const cap = 2.0;
    final body = Rect.fromLTWH(
      0.5,
      0.5,
      size.width - cap - 1.5,
      size.height - 1,
    );
    final faint = color.withValues(alpha: 0.4);
    canvas.drawRRect(
      RRect.fromRectAndRadius(body, const Radius.circular(4)),
      Paint()
        ..color = faint
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(body.deflate(2), const Radius.circular(2.5)),
      Paint()..color = color,
    );
    canvas.drawRRect(
      RRect.fromLTRBR(
        size.width - cap,
        size.height / 2 - 2,
        size.width,
        size.height / 2 + 2,
        const Radius.circular(1),
      ),
      Paint()..color = faint,
    );
  }

  @override
  bool shouldRepaint(_Battery old) => old.color != color;
}
