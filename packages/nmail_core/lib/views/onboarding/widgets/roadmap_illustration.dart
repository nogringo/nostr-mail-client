import 'package:flutter/material.dart';

import 'animated_illustration.dart';
import 'roadmap_painter.dart';

class RoadmapIllustration extends StatelessWidget {
  const RoadmapIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    return const AnimatedIllustration(
      size: RoadmapPainter.size,
      duration: Duration(seconds: 7),
      stillFrame: 0.7,
      painter: RoadmapPainter.new,
    );
  }
}
