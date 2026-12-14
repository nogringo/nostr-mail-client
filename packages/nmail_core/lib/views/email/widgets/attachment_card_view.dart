import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/utils/get_attachements.dart';
import 'package:nmail_core/utils/platform_helper.dart';
import 'package:nmail_core/utils/share_origin.dart';
import 'package:nmail_core/views/email/attachment_actions.dart';
import 'package:nmail_core/views/email/widgets/image_thumbnail_view.dart';
import 'package:nmail_core/views/email/widgets/pdf_thumbnail_view.dart';
import 'package:nmail_core/views/shared/show_context_menu.dart';

enum _AttachmentAction { download, share }

class AttachmentCardView extends StatelessWidget {
  /// As the sender wrote it, or null when they gave none.
  final String? filename;
  final String contentType;
  final int size;

  /// Called for images only.
  final Future<Uint8List?> Function() thumbnail;
  final AttachmentBytes load;

  const AttachmentCardView({
    super.key,
    required this.filename,
    required this.contentType,
    required this.size,
    required this.thumbnail,
    required this.load,
  });

  /// A menu at [position] on a right click, a bottom sheet on a long press.
  Future<void> _showMenu(
    BuildContext context,
    String filename, [
    Offset? position,
  ]) async {
    final l = AppLocalizations.of(context);
    final actions = [
      (_AttachmentAction.download, Icons.download, l.emailDownload),
      if (PlatformHelper.canShareFiles)
        (_AttachmentAction.share, Icons.adaptive.share, l.emailShare),
    ];

    final action = position != null
        ? await showContextMenu<_AttachmentAction>(
            context,
            position: position,
            children: (menuContext) => [
              for (final (action, icon, label) in actions)
                MenuItemButton(
                  leadingIcon: Icon(icon),
                  onPressed: () => Navigator.pop(menuContext, action),
                  child: Text(label),
                ),
            ],
          )
        : await showModalBottomSheet<_AttachmentAction>(
            context: context,
            showDragHandle: true,
            builder: (sheetContext) => SafeArea(
              child: Wrap(
                children: [
                  for (final (action, icon, label) in actions)
                    ListTile(
                      leading: Icon(icon),
                      title: Text(label),
                      onTap: () => Navigator.pop(sheetContext, action),
                    ),
                ],
              ),
            ),
          );
    if (action == null || !context.mounted) return;
    switch (action) {
      case _AttachmentAction.download:
        saveAttachment(filename, load);
      case _AttachmentAction.share:
        shareAttachment(filename, load, origin: shareOriginOf(context));
    }
  }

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
      child: GestureDetector(
        onSecondaryTapUp: (details) =>
            _showMenu(context, filename, details.globalPosition),
        child: Material(
          type: MaterialType.transparency,
          borderRadius: borderRadius,
          clipBehavior: Clip.antiAlias,
          child: Semantics(
            button: true,
            child: InkWell(
              onTap: () =>
                  openAttachment(filename: filename, kind: kind, load: load),
              onLongPress: () => _showMenu(context, filename),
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
                            // A long press opens the card's menu.
                            triggerMode: TooltipTriggerMode.manual,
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
      ),
    );
  }
}
