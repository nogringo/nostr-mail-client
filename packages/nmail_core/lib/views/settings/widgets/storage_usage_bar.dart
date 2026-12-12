import 'dart:math';

import 'package:flutter/material.dart';

typedef StorageUsageSegment = ({int bytes, Color color});

/// Bar split in proportion to the space each kind of data takes, an empty
/// track until there is something to show.
class StorageUsageBar extends StatelessWidget {
  const StorageUsageBar({super.key, required this.segments});

  final List<StorageUsageSegment> segments;

  @override
  Widget build(BuildContext context) {
    final shown = segments.where((segment) => segment.bytes > 0).toList();
    final total = shown.fold(0, (sum, segment) => sum + segment.bytes);

    return ClipRRect(
      borderRadius: BorderRadius.circular(4),
      child: SizedBox(
        height: 8,
        child: shown.isEmpty
            ? ColoredBox(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
              )
            : Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 2,
                children: [
                  for (final segment in shown)
                    Expanded(
                      flex: max(1, segment.bytes * 1000 ~/ total),
                      child: ColoredBox(color: segment.color),
                    ),
                ],
              ),
      ),
    );
  }
}
