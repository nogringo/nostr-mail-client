import 'package:flutter/material.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/utils/get_attachements.dart';
import 'package:nmail_core/views/email/email_controller.dart';

class EmailNotDownloadedView extends StatelessWidget {
  const EmailNotDownloadedView({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final controller = EmailController.to;
    final size = controller.email?.blobSize;
    final isDownloading = controller.isDownloadingBody;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 32),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.cloud_download_outlined,
              size: 48,
              color: colorScheme.onSurfaceVariant,
            ),
            const SizedBox(height: 16),
            Text(
              l.emailNotDownloadedDescription,
              textAlign: TextAlign.center,
              style: TextStyle(color: colorScheme.onSurfaceVariant),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: isDownloading ? null : controller.downloadBody,
              icon: isDownloading
                  ? const SizedBox.square(
                      dimension: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.download),
              label: Text(
                size == null
                    ? l.emailDownload
                    : l.emailDownloadSized(formatFileSize(size, l)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
