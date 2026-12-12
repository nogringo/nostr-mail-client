import 'package:flutter/material.dart';

import 'package:nmail_core/utils/segmented_list_shape.dart';

/// One limit choice. The picked row detaches from the group with its own
/// full rounding, so the selection reads without relying on colour alone.
class DownloadLimitOptionTile extends StatelessWidget {
  const DownloadLimitOptionTile({
    super.key,
    required this.bytes,
    required this.label,
    required this.limit,
    required this.onSelected,
    required this.index,
    required this.count,
  });

  final int? bytes;
  final String label;
  final ValueNotifier<int?> limit;
  final ValueChanged<int?> onSelected;
  final int index;
  final int count;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: segmentedListGap / 2,
      ),
      child: ValueListenableBuilder(
        valueListenable: limit,
        builder: (context, current, _) {
          final isSelected = current == bytes;
          return Material(
            type: MaterialType.transparency,
            child: ListTile(
              selected: isSelected,
              tileColor: colorScheme.surfaceContainerHigh,
              selectedTileColor: colorScheme.secondaryContainer,
              selectedColor: colorScheme.onSecondaryContainer,
              shape: segmentedListShape(
                index: index,
                count: count,
                isSelected: isSelected,
              ),
              minTileHeight: 56,
              title: Text(label),
              onTap: () {
                if (!isSelected) onSelected(bytes);
                Navigator.pop(context);
              },
            ),
          );
        },
      ),
    );
  }
}
