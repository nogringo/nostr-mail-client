import 'package:flutter/material.dart';

import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/utils/download_limit_label.dart';
import 'download_limit_option_tile.dart';
import 'settings_group.dart';

/// The limit choices, shared by the dialog and the bottom sheet.
class DownloadLimitOptionsList extends StatelessWidget {
  const DownloadLimitOptionsList({
    super.key,
    required this.limit,
    required this.onSelected,
  });

  final ValueNotifier<int?> limit;
  final ValueChanged<int?> onSelected;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);

    return SettingsGroup(
      rows: [
        for (final bytes in downloadLimitChoices)
          (index, count) => DownloadLimitOptionTile(
            bytes: bytes,
            label: downloadLimitLabel(bytes, l),
            limit: limit,
            onSelected: onSelected,
            index: index,
            count: count,
          ),
      ],
    );
  }
}
