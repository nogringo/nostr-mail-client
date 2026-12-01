import 'package:flutter/material.dart';

import 'animated_illustration.dart';
import 'provider_switch_painter.dart';

class ProviderSwitchIllustration extends StatelessWidget {
  const ProviderSwitchIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    return const AnimatedIllustration(
      size: ProviderSwitchPainter.size,
      duration: Duration(seconds: 9),
      stillFrame: 0,
      painter: ProviderSwitchPainter.new,
    );
  }
}
