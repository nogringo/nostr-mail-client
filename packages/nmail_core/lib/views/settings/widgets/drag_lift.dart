import 'package:flutter/widgets.dart';

/// How far the floating copy of a dragged row has lifted off its list, from 0
/// at rest to 1 once picked up.
class DragLift extends InheritedWidget {
  const DragLift({super.key, required this.progress, required super.child});

  final double progress;

  static double of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<DragLift>()?.progress ?? 0;

  @override
  bool updateShouldNotify(DragLift oldWidget) => progress != oldWidget.progress;
}
