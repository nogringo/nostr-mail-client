import 'package:flutter/material.dart';

import 'package:nmail_core/utils/segmented_list_shape.dart';

/// One choice of the signature picker. The check marks the picked row, as in
/// the language picker.
class SignatureOptionTile extends StatelessWidget {
  const SignatureOptionTile({
    super.key,
    required this.id,
    required this.label,
    required this.isSelected,
    required this.index,
    required this.count,
  });

  final String? id;
  final String label;
  final bool isSelected;
  final int index;
  final int count;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isAlone = count == 1;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: segmentedListGap / 2,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: ListTile(
          selected: isSelected,
          tileColor: colorScheme.surfaceContainerHigh,
          selectedTileColor: colorScheme.secondaryContainer,
          selectedColor: colorScheme.onSecondaryContainer,
          shape: isAlone
              ? const StadiumBorder()
              : segmentedListShape(
                  index: index,
                  count: count,
                  isSelected: isSelected,
                ),
          contentPadding: isAlone
              ? const EdgeInsets.symmetric(horizontal: 24)
              : null,
          minTileHeight: 56,
          title: Text(label, overflow: TextOverflow.ellipsis),
          trailing: isSelected ? const Icon(Icons.check) : null,
          onTap: () => Navigator.pop(context, (id: id)),
        ),
      ),
    );
  }
}
