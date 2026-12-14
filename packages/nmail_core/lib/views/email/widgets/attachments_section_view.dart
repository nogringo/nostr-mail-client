import 'package:flutter/material.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/utils/get_attachements.dart';
import 'package:nmail_core/views/email/widgets/attachment_card_view.dart';

class AttachmentsSectionView extends StatelessWidget {
  final List<AttachmentCardView> cards;
  final VoidCallback onDownloadAll;

  const AttachmentsSectionView({
    super.key,
    required this.cards,
    required this.onDownloadAll,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final totalSize = cards.fold<int>(0, (sum, card) => sum + card.size);
    final totalSizeText = formatFileSize(totalSize, l);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: [
            Text(
              l.emailAttachmentsTitle,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            if (cards.length > 1)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Chip(
                    avatar: Icon(Icons.folder_zip),
                    label: Text(totalSizeText),
                    shape: StadiumBorder(),
                  ),
                  const SizedBox(width: 8),
                  FilledButton.icon(
                    onPressed: onDownloadAll,
                    icon: const Icon(Icons.file_download),
                    label: Text(l.emailDownloadAll),
                  ),
                ],
              ),
          ],
        ),
        const SizedBox(height: 12),
        LayoutBuilder(
          builder: (context, constraints) {
            const spacing = 12.0;
            final columns = ((constraints.maxWidth + spacing) / (140 + spacing))
                .floor()
                .clamp(1, cards.length);
            final cardWidth =
                ((constraints.maxWidth - spacing * (columns - 1)) / columns)
                    .clamp(0.0, 200.0);

            return Wrap(
              spacing: spacing,
              runSpacing: 8,
              children: [
                for (final card in cards)
                  SizedBox(width: cardWidth, child: card),
              ],
            );
          },
        ),
      ],
    );
  }
}
