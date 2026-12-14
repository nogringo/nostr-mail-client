import 'package:flutter/material.dart';
import 'package:ndk/ndk.dart';

import 'package:nmail_core/l10n/generated/app_localizations.dart';

class EmailSourceContent extends StatelessWidget {
  final bool isLoading;
  final String? source;
  final String? senderPubkey;

  const EmailSourceContent({
    super.key,
    required this.isLoading,
    required this.source,
    this.senderPubkey,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final monospace = theme.textTheme.bodySmall?.copyWith(
      fontFamily: 'monospace',
      height: 1.4,
    );

    if (isLoading) {
      return const Padding(
        padding: EdgeInsets.all(32),
        child: Center(child: CircularProgressIndicator()),
      );
    }

    final source = this.source;
    if (source == null) {
      return Padding(
        padding: const EdgeInsets.all(32),
        child: Center(child: Text(l.emailRawContentUnavailable)),
      );
    }

    final senderPubkey = this.senderPubkey;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (senderPubkey != null) ...[
            SelectableText(
              l.emailSenderNpub(Nip19.encodePubKey(senderPubkey)),
              style: monospace?.copyWith(color: theme.colorScheme.primary),
            ),
            const Divider(height: 24),
          ],
          // Same web Cmd+C selection shift as the plain text body.
          SelectableText(source.replaceAll('\r\n', '\n'), style: monospace),
        ],
      ),
    );
  }
}
