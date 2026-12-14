import 'package:flutter/material.dart';
import 'package:nostr_mail/nostr_mail.dart';
import 'package:nmail_core/utils/inline_image_source.dart';
import 'package:nmail_core/views/email/email_controller.dart';
import 'package:nmail_core/views/email/widgets/html_body_view.dart';

import 'attachment_card_view.dart';
import 'attachments_section_view.dart';
import 'plain_text_body_view.dart';

class EmailBodyView extends StatelessWidget {
  final Email email;

  const EmailBodyView({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    final controller = EmailController.to;
    final emailHtml = controller.emailHtml;

    // An image the body displays inline is part of the message, not something
    // to offer for download alongside it.
    final inlineCids = emailHtml?.inlineImageCids ?? const <String>{};
    final attachments = email.attachmentRefs
        .where((ref) => !inlineCids.contains(normalizeContentId(ref.contentId)))
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Attachments section
        if (attachments.isNotEmpty) ...[
          AttachmentsSectionView(
            cards: [
              for (final ref in attachments)
                AttachmentCardView(
                  filename: ref.filename,
                  contentType: ref.contentType,
                  size: ref.size,
                  thumbnail: () => controller.thumbnailBytes(email, ref),
                  onOpen: (filename, kind) => controller.handleAttachmentTap(
                    ref,
                    filename: filename,
                    kind: kind,
                  ),
                ),
            ],
            onDownloadAll: () => controller.downloadAllAttachments(attachments),
          ),
          const Divider(height: 32),
        ],
        // Email body
        if (emailHtml != null)
          HtmlBodyView(
            emailHtml: emailHtml,
            images: controller,
            showImages: controller.showImages,
            onShowImages: controller.loadImages,
          )
        else
          PlainTextBodyView(text: email.body),
      ],
    );
  }
}
