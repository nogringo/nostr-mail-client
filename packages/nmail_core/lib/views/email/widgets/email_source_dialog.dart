import 'package:flutter/material.dart';

import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'email_source_content.dart';
import 'email_source_copy_button.dart';

/// Mobile (<600px): bottom sheet. Desktop: centered dialog.
///
/// [senderPubkey] is shown above the source when given.
Future<void> showEmailSourceDialog(
  BuildContext context, {
  required Future<String?> source,
  String? senderPubkey,
}) {
  final dialog = EmailSourceDialog(source: source, senderPubkey: senderPubkey);
  if (MediaQuery.sizeOf(context).width < 600) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => SafeArea(child: dialog),
    );
  }

  return showDialog(
    context: context,
    builder: (context) => Dialog(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 700, maxHeight: 700),
        child: dialog,
      ),
    ),
  );
}

class EmailSourceDialog extends StatelessWidget {
  final Future<String?> source;
  final String? senderPubkey;

  const EmailSourceDialog({super.key, required this.source, this.senderPubkey});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return FutureBuilder<String?>(
      future: source,
      builder: (context, snapshot) {
        final isLoading = snapshot.connectionState != ConnectionState.done;
        final source = snapshot.data;
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 8, 12),
              child: Row(
                children: [
                  Icon(Icons.code, color: theme.colorScheme.primary),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      l.emailActionViewSource,
                      style: theme.textTheme.titleLarge,
                    ),
                  ),
                  EmailSourceCopyButton(source: source),
                  const CloseButton(),
                ],
              ),
            ),
            const Divider(height: 1),
            Flexible(
              child: EmailSourceContent(
                isLoading: isLoading,
                source: source,
                senderPubkey: senderPubkey,
              ),
            ),
          ],
        );
      },
    );
  }
}
