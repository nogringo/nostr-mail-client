import 'package:flutter/material.dart';

typedef IllustrationPainterBuilder =
    CustomPainter Function({
      required Animation<double> progress,
      required ColorScheme colorScheme,
    });

class AnimatedIllustration extends StatefulWidget {
  const AnimatedIllustration({
    super.key,
    required this.size,
    required this.duration,
    required this.stillFrame,
    required this.painter,
  });

  final Size size;
  final Duration duration;

  /// Frame shown, as a fraction of [duration], when animations are disabled.
  final double stillFrame;
  final IllustrationPainterBuilder painter;

  @override
  State<AnimatedIllustration> createState() => _AnimatedIllustrationState();
}

class _AnimatedIllustrationState extends State<AnimatedIllustration>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: widget.duration,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = widget.stillFrame;
    } else if (!_controller.isAnimating) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: CustomPaint(
        size: widget.size,
        painter: widget.painter(
          progress: _controller,
          colorScheme: Theme.of(context).colorScheme,
        ),
      ),
    );
  }
}
