import 'dart:math';

import 'package:flutter/material.dart';

typedef StorageUsageSegment = ({int bytes, Color color});

const _height = 8.0;
const _gap = 2.0;

/// Bar split in proportion to the space each kind of data takes, an empty
/// track until there is something to show. No segment gets narrower than the
/// bar is high, so the smallest still reads as one.
class StorageUsageBar extends StatelessWidget {
  const StorageUsageBar({super.key, required this.segments});

  final List<StorageUsageSegment> segments;

  @override
  Widget build(BuildContext context) {
    final shown = segments.where((segment) => segment.bytes > 0).toList();

    return ClipRRect(
      borderRadius: BorderRadius.circular(_height / 2),
      child: SizedBox(
        height: _height,
        child: shown.isEmpty
            ? ColoredBox(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
              )
            : LayoutBuilder(
                builder: (context, constraints) {
                  final widths = _segmentWidths(
                    [for (final segment in shown) segment.bytes],
                    constraints.maxWidth - _gap * (shown.length - 1),
                  );
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: _gap,
                    children: [
                      for (var i = 0; i < shown.length; i++)
                        SizedBox(
                          width: widths[i],
                          child: ColoredBox(color: shown[i].color),
                        ),
                    ],
                  );
                },
              ),
      ),
    );
  }
}

/// Shares [width] in proportion to [bytes], raising the small shares to the
/// minimum and taking the difference from the others, in proportion too.
List<double> _segmentWidths(List<int> bytes, double width) {
  final minWidth = min(_height, width / bytes.length);
  final atMin = <int>{};
  while (true) {
    var restBytes = 0;
    for (var i = 0; i < bytes.length; i++) {
      if (!atMin.contains(i)) restBytes += bytes[i];
    }
    final restWidth = width - atMin.length * minWidth;
    double share(int i) => bytes[i] * restWidth / restBytes;
    final belowMin = [
      for (var i = 0; i < bytes.length; i++)
        if (!atMin.contains(i) && share(i) < minWidth) i,
    ];
    if (belowMin.isEmpty) {
      return [
        for (var i = 0; i < bytes.length; i++)
          atMin.contains(i) ? minWidth : share(i),
      ];
    }
    atMin.addAll(belowMin);
  }
}
