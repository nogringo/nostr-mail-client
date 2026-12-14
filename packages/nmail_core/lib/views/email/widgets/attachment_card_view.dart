import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/utils/get_attachements.dart';
import 'package:nmail_core/views/email/widgets/image_thumbnail_view.dart';
import 'package:nmail_core/views/email/widgets/pdf_thumbnail_view.dart';

class AttachmentCardView extends StatelessWidget {
  /// As the sender wrote it, or null when they gave none.
  final String? filename;
  final String contentType;
  final int size;

  /// Called for images only.
  final Future<Uint8List?> Function() thumbnail;
  final void Function(String filename, AttachmentKind kind) onOpen;

  const AttachmentCardView({
    super.key,
    required this.filename,
    required this.contentType,
    required this.size,
    required this.thumbnail,
    required this.onOpen,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final filename = attachmentFilename(
      this.filename,
      contentType: contentType,
      l: l,
    );
    final kind = attachmentKind(filename, contentType: contentType, size: size);
    final sizeText = formatFileSize(size, l);
    final borderRadius = BorderRadius.circular(16);

    return ConstrainedBox(
      constraints: const BoxConstraints(minWidth: 140, maxWidth: 200),
      child: Material(
        type: MaterialType.transparency,
        borderRadius: borderRadius,
        clipBehavior: Clip.antiAlias,
        child: Semantics(
          button: true,
          child: InkWell(
            onTap: () => onOpen(filename, kind),
            borderRadius: borderRadius,
            child: Ink(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.secondaryContainer,
                borderRadius: borderRadius,
                border: Border.all(
                  color: Theme.of(
                    context,
                  ).colorScheme.outline.withValues(alpha: 0.5),
                  width: 1,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  switch (kind) {
                    AttachmentKind.image => ImageThumbnailView(
                      data: thumbnail(),
                    ),
                    AttachmentKind.pdf => const PdfThumbnailView(),
                    _ => Icon(
                      getAttachmentIcon(filename),
                      size: 24,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  },
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Tooltip(
                          message: filename,
                          child: Text(
                            filename,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: Theme.of(
                                context,
                              ).colorScheme.onSecondaryContainer,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (size > 0) ...[
                          const SizedBox(height: 2),
                          Text(
                            sizeText,
                            style: TextStyle(
                              fontSize: 10,
                              color: Theme.of(
                                context,
                              ).colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
