import 'package:flutter/material.dart';
import 'package:nostr_mail/nostr_mail.dart';

import 'package:nmail_core/models/mailbox.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import '../email_controller.dart';
import 'delivery_details_sheet.dart';

class EmailAction {
  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  const EmailAction({
    required this.icon,
    required this.label,
    required this.onPressed,
  });
}

class EmailActions {
  final List<EmailAction> primary;
  final EmailAction delete;

  const EmailActions({required this.primary, required this.delete});
}

/// `mailbox` is null for share-link entry (`/:nostrId`): no known mailbox
/// context, so mailbox-specific actions (mark-read, archive/unarchive)
/// are conservatively hidden.
EmailActions buildEmailActions(
  BuildContext context,
  AppLocalizations l,
  EmailController controller,
  Mailbox? mailbox,
) {
  final showsUnread = mailbox?.showsUnread ?? false;
  final isInArchive = mailbox?.isArchive ?? false;
  final isInTrash = mailbox?.isTrash ?? false;
  final isUnknown = mailbox == null;
  // A verdict, offered by the banner above the email, files these.
  final isScreened =
      (mailbox?.isRequests ?? false) || (mailbox?.isSpam ?? false);
  final canFile = !isInTrash && !isScreened && controller.summary != null;
  final canBlockSender = !isUnknown && !isScreened && !controller.isFromMe;
  final delivery = controller.delivery;
  // Replies, forwards and the source are made of the body.
  final hasBody =
      controller.email?.isDownloaded ??
      controller.summary?.isDownloaded ??
      true;

  return EmailActions(
    primary: [
      if (isInTrash)
        EmailAction(
          icon: Icons.restore_from_trash,
          label: l.emailRestore,
          onPressed: controller.restoreEmail,
        )
      else if (isInArchive)
        EmailAction(
          icon: Icons.unarchive,
          label: l.emailActionUnarchive,
          onPressed: controller.unarchiveEmail,
        ),
      if (hasBody) ...[
        EmailAction(
          icon: Icons.reply,
          label: l.emailActionReply,
          onPressed: controller.replyEmail,
        ),
        if (controller.shouldShowReplyAll)
          EmailAction(
            icon: Icons.reply_all,
            label: l.emailActionReplyAll,
            onPressed: controller.replyAllEmail,
          ),
        EmailAction(
          icon: Icons.forward,
          label: l.emailActionForward,
          onPressed: controller.forwardEmail,
        ),
      ],
      if (!isInTrash && !isInArchive && !isUnknown && !isScreened)
        EmailAction(
          icon: Icons.archive,
          label: l.emailActionArchive,
          onPressed: controller.archiveEmail,
        ),
      if (canFile) ...[
        EmailAction(
          icon: Icons.drive_file_move_outlined,
          label: l.mailboxMoveTo,
          onPressed: () => controller.moveTo(context),
        ),
        EmailAction(
          icon: Icons.label_outline,
          label: l.mailboxTags,
          onPressed: () => controller.editTags(context),
        ),
      ],
      if (showsUnread)
        EmailAction(
          icon: controller.isEmailRead
              ? Icons.mark_email_unread
              : Icons.mark_email_read,
          label: controller.isEmailRead
              ? l.emailActionMarkUnread
              : l.emailActionMarkRead,
          onPressed: controller.toggleReadStatus,
        ),
      if (canBlockSender)
        EmailAction(
          icon: Icons.block,
          label: l.senderBlock,
          onPressed: () =>
              controller.setSenderVerdict(context, SenderVerdict.block),
        ),
      if (delivery != null && delivery.delivery != null)
        EmailAction(
          icon: Icons.outbox_outlined,
          label: l.emailDeliveryTitle,
          onPressed: () => showDeliveryDetails(context, delivery),
        ),
      EmailAction(
        icon: Icons.info_outline,
        label: l.emailActionNip59,
        onPressed: controller.showNip59Events,
      ),
      EmailAction(
        icon: Icons.repeat,
        label: l.emailActionRepost,
        onPressed: controller.repostEmail,
      ),
      if (hasBody) ...[
        EmailAction(
          icon: Icons.download,
          label: l.emailActionDownload,
          onPressed: controller.downloadEmail,
        ),
        EmailAction(
          icon: Icons.code,
          label: l.emailActionViewSource,
          onPressed: controller.showEmailSource,
        ),
      ],
    ],
    delete: EmailAction(
      icon: Icons.delete_outline,
      label: l.actionDelete,
      onPressed: () => controller.deleteEmail(context),
    ),
  );
}
