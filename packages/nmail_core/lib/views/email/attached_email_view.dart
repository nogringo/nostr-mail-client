import 'dart:typed_data';

import 'package:enough_mail_plus/enough_mail.dart';
import 'package:flutter/material.dart';

import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/utils/responsive_helper.dart';
import 'package:nmail_core/views/email/attached_email_controller.dart';
import 'package:nmail_core/views/email/widgets/attachment_card_view.dart';
import 'package:nmail_core/views/email/widgets/attachments_section_view.dart';
import 'package:nmail_core/views/email/widgets/email_source_dialog.dart';
import 'package:nmail_core/views/email/widgets/html_body_view.dart';
import 'package:nmail_core/views/email/widgets/person_anchor.dart';
import 'package:nmail_core/views/email/widgets/plain_text_body_view.dart';
import 'package:nmail_core/views/email/widgets/recipients_list_view.dart';
import 'package:nmail_core/views/email/widgets/sender_row_view.dart';
import 'package:nmail_core/views/email/widgets/share_button.dart';
import 'package:nmail_core/views/shared/window_caption_inset.dart';
import 'package:nmail_core/widgets/controller_builder.dart';

/// Each attached email opens on top of the one it came in, as deep as they go.
Future<void> showAttachedEmailPage(
  BuildContext context, {
  required String filename,
  required Future<Uint8List?> data,
  VoidCallback? onDownload,
  void Function(Rect? origin)? onShare,
}) {
  return Navigator.of(context, rootNavigator: true).push(
    MaterialPageRoute(
      builder: (context) => ControllerBuilder(
        create: () => AttachedEmailController(data),
        builder: (context, controller) => AttachedEmailView(
          filename: filename,
          controller: controller,
          onDownload: onDownload,
          onShare: onShare,
        ),
      ),
    ),
  );
}

class AttachedEmailView extends StatelessWidget {
  const AttachedEmailView({
    super.key,
    required this.filename,
    required this.controller,
    this.onDownload,
    this.onShare,
  });

  final String filename;
  final AttachedEmailController controller;
  final VoidCallback? onDownload;
  final void Function(Rect? origin)? onShare;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final message = controller.message;
    final source = controller.source;

    return WindowCaptionInset(
      child: Scaffold(
        appBar: AppBar(
          title: Text(filename, maxLines: 1, overflow: TextOverflow.ellipsis),
          actionsPadding: .only(right: 8),
          actions: [
            if (source != null)
              IconButton(
                icon: const Icon(Icons.code),
                tooltip: l.emailActionViewSource,
                onPressed: () => showEmailSourceDialog(
                  context,
                  source: Future.value(source),
                ),
              ),
            if (onShare case final onShare?) ShareButton(onShare: onShare),
            if (onDownload != null)
              IconButton(
                icon: const Icon(Icons.download),
                tooltip: l.emailActionDownload,
                onPressed: onDownload,
              ),
          ],
        ),
        body: controller.isLoading
            ? const Center(child: CircularProgressIndicator())
            : message == null
            ? Center(child: Text(l.emailRawContentUnavailable))
            : SafeArea(
                top: false,
                child: SingleChildScrollView(
                  child: ResponsiveCenter(
                    maxWidth: 800,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: _buildEmail(context, l, message),
                  ),
                ),
              ),
      ),
    );
  }

  Widget _buildEmail(
    BuildContext context,
    AppLocalizations l,
    MimeMessage message,
  ) {
    final subject = message.decodeSubject();
    final sender = controller.sender;
    final to = message.to ?? const [];
    final cc = message.cc ?? const [];
    final bcc = message.bcc ?? const [];
    final recipientCount = to.length + cc.length + bcc.length;
    final emailHtml = controller.emailHtml;
    final attachments = controller.attachments;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SelectableText(
            (subject?.isNotEmpty ?? false) ? subject! : l.emailNoSubject,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
          ),
        ),
        const SizedBox(height: 8),
        PersonAnchor(
          person: sender,
          builder: (context, open) => Semantics(
            button: true,
            child: InkWell(
              onTap: open,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: SenderRowView(
                  sender: sender,
                  date: message.decodeDate(),
                  recipientCount: recipientCount,
                  showRecipients: controller.showRecipients,
                  onToggleRecipients: recipientCount > 0
                      ? controller.toggleRecipients
                      : null,
                ),
              ),
            ),
          ),
        ),
        if (controller.showRecipients) ...[
          const SizedBox(height: 4),
          RecipientsListView(to: to, cc: cc, bcc: bcc),
        ],
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (attachments.isNotEmpty) ...[
                AttachmentsSectionView(
                  cards: [
                    for (final part in attachments)
                      AttachmentCardView(
                        filename: part.filename,
                        contentType: part.contentType,
                        size: part.bytes.length,
                        thumbnail: () => part.data,
                        load: () => part.data,
                      ),
                  ],
                  onDownloadAll: controller.downloadAllAttachments,
                ),
                const Divider(height: 32),
              ],
              if (emailHtml != null)
                HtmlBodyView(
                  emailHtml: emailHtml,
                  images: controller,
                  showImages: controller.showImages,
                  onShowImages: controller.loadImages,
                )
              else
                PlainTextBodyView(text: controller.plainText),
            ],
          ),
        ),
      ],
    );
  }
}
