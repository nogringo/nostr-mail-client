import 'package:flutter/material.dart';

import 'drag_lift.dart';
import 'settings_group.dart';

/// [SettingsGroup] whose item rows can be dragged into a new order, with the
/// [footer] rows staying in place below them.
///
/// Item rows read [DragLift] to draw their own lifted state, since only they
/// know their shape.
class ReorderableSettingsGroup extends StatelessWidget {
  const ReorderableSettingsGroup({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
    required this.onReorderItem,
    this.footer = const [],
  });

  final int itemCount;

  /// Each row needs a key that follows its item.
  final SettingsRowBuilder itemBuilder;
  final ReorderCallback onReorderItem;
  final List<SettingsRowBuilder> footer;

  @override
  Widget build(BuildContext context) {
    final count = itemCount + footer.length;

    return ReorderableListView.builder(
      shrinkWrap: true,
      primary: false,
      physics: const NeverScrollableScrollPhysics(),
      buildDefaultDragHandles: false,
      itemCount: itemCount,
      itemBuilder: (context, index) => itemBuilder(index, count),
      onReorderItem: onReorderItem,
      proxyDecorator: (child, index, animation) => AnimatedBuilder(
        animation: animation,
        builder: (context, child) => DragLift(
          progress: Curves.easeInOut.transform(animation.value),
          child: child!,
        ),
        child: child,
      ),
      footer: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (offset, row) in footer.indexed)
            row(itemCount + offset, count),
        ],
      ),
    );
  }
}
