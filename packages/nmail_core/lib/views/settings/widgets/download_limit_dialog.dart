import 'package:flutter/material.dart';

import 'package:nmail_core/l10n/generated/app_localizations.dart';

class DownloadLimitDialog extends StatelessWidget {
  const DownloadLimitDialog({
    super.key,
    required this.title,
    required this.options,
  });

  final String title;
  final Widget options;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;

    return AlertDialog(
      // The default dialog surface is surfaceContainerHigh, the tile colour itself.
      backgroundColor: colorScheme.surfaceContainerLow,
      title: Text(title),
      contentPadding: const EdgeInsets.symmetric(vertical: 8),
      content: SizedBox(
        width: 320,
        child: SingleChildScrollView(child: options),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l.actionCancel),
        ),
      ],
    );
  }
}
