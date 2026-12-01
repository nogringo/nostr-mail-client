import 'package:flutter/material.dart';

/// The Android status bar of a store screenshot, with the punch-hole camera
/// of a phone.
class AndroidStatusBar extends StatelessWidget {
  final double height;
  final Color color;
  final bool tablet;

  const AndroidStatusBar({
    super.key,
    required this.height,
    required this.color,
    required this.tablet,
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: SizedBox(
        height: height,
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (!tablet)
              const Center(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: Color(0xFF000000),
                    shape: BoxShape.circle,
                  ),
                  child: SizedBox.square(dimension: 13),
                ),
              ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Text(
                    '9:41',
                    style: TextStyle(
                      fontFamily: 'Roboto',
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: color,
                      height: 1,
                    ),
                  ),
                  const Spacer(),
                  for (final icon in [
                    Icons.wifi,
                    Icons.signal_cellular_4_bar,
                    Icons.battery_full,
                  ])
                    Icon(icon, size: 16, color: color),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
