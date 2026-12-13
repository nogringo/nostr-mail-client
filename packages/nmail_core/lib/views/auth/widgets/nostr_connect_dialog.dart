import 'package:flutter/material.dart';
import 'package:ndk_flutter/ndk_flutter.dart';

import 'package:nmail_core/controllers/nostr_connect_controller.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';

class NostrConnectDialog extends StatelessWidget {
  const NostrConnectDialog({super.key, required this.controller});

  final NostrConnectController controller;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final hasFailed = controller.hasFailed;
        final hasCopiedUrl = controller.hasCopiedUrl;
        return AlertDialog(
          title: Text(l.authNostrConnectTitle),
          content: SizedBox(
            width: 280,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  hasFailed ? l.authNostrConnectFailed : l.authNostrConnectHint,
                  style: hasFailed ? TextStyle(color: colorScheme.error) : null,
                ),
                if (!hasFailed) ...[
                  const SizedBox(height: 16),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    // Black on white whatever the theme, so every scanner reads it.
                    child: QrCodeView(data: controller.url),
                  ),
                ],
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(l.actionCancel),
            ),
            if (!hasFailed)
              FilledButton.icon(
                onPressed: controller.copyUrl,
                icon: Icon(hasCopiedUrl ? Icons.check : Icons.copy),
                label: Text(hasCopiedUrl ? l.authCopied : l.authCopyLink),
              ),
          ],
        );
      },
    );
  }
}
