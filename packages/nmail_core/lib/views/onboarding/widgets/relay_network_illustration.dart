import 'package:flutter/material.dart';

import 'animated_illustration.dart';
import 'relay_network_painter.dart';

class RelayNetworkIllustration extends StatelessWidget {
  const RelayNetworkIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    return const AnimatedIllustration(
      size: RelayNetworkPainter.size,
      duration: Duration(seconds: 7),
      stillFrame: 0.63,
      painter: RelayNetworkPainter.new,
    );
  }
}
