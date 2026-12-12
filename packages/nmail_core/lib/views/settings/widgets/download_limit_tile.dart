import 'package:flutter/material.dart';

import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/utils/download_limit_label.dart';
import 'package:nmail_core/utils/segmented_list_shape.dart';
import 'show_download_limit_picker.dart';

class DownloadLimitTile extends StatelessWidget {
  const DownloadLimitTile({
    super.key,
    required this.icon,
    required this.title,
    required this.limit,
    required this.onSelected,
    required this.index,
    required this.count,
  });

  final IconData icon;
  final String title;
  final ValueNotifier<int?> limit;
  final ValueChanged<int?> onSelected;
  final int index;
  final int count;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: segmentedListGap / 2,
      ),
      child: ValueListenableBuilder(
        valueListenable: limit,
        builder: (context, bytes, _) => Material(
          type: MaterialType.transparency,
          child: ListTile(
            tileColor: colorScheme.surfaceContainerHigh,
            shape: segmentedListShape(index: index, count: count),
            minTileHeight: 72,
            leading: Icon(icon),
            title: Text(title),
            subtitle: Text(downloadLimitLabel(bytes, l)),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => showDownloadLimitPicker(
              context,
              title: title,
              limit: limit,
              onSelected: onSelected,
            ),
          ),
        ),
      ),
    );
  }
}
