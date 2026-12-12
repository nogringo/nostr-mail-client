import 'package:flutter/material.dart';

import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/utils/get_attachements.dart';
import 'package:nmail_core/utils/segmented_list_shape.dart';

/// Settings row showing the space one kind of data takes, a spinner while
/// [bytes] is still being measured.
class StorageUsageTile extends StatelessWidget {
  const StorageUsageTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.bytes,
    required this.index,
    required this.count,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final int? bytes;
  final int index;
  final int count;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bytes = this.bytes;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: segmentedListGap / 2,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: ListTile(
          tileColor: theme.colorScheme.surfaceContainerHigh,
          shape: segmentedListShape(index: index, count: count),
          minTileHeight: 56,
          leading: Icon(icon),
          title: Text(title),
          subtitle: Text(subtitle),
          trailing: bytes == null
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(
                  formatFileSize(bytes, AppLocalizations.of(context)),
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
        ),
      ),
    );
  }
}
