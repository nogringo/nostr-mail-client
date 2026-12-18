import 'package:flutter/material.dart';

import 'package:nmail_core/l10n/generated/app_localizations.dart';

/// Fills the reading pane while no email is open.
class ReadingPaneEmpty extends StatelessWidget {
  const ReadingPaneEmpty({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.onSurfaceVariant;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.mail_outline, size: 48, color: color),
            const SizedBox(height: 16),
            Text(
              AppLocalizations.of(context).inboxReadingPaneEmpty,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium?.copyWith(color: color),
            ),
          ],
        ),
      ),
    );
  }
}
