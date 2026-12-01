import 'package:flutter/material.dart';

import 'animated_illustration.dart';
import 'gift_wrap_painter.dart';

class GiftWrapIllustration extends StatelessWidget {
  const GiftWrapIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    return const AnimatedIllustration(
      size: GiftWrapPainter.size,
      duration: Duration(seconds: 8),
      stillFrame: 0.53,
      painter: GiftWrapPainter.new,
    );
  }
}
