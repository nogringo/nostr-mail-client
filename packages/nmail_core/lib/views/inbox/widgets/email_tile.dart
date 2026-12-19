import 'dart:ui' show SemanticsHitTestBehavior;

import 'package:enough_mail_plus/enough_mail.dart' hide Mailbox;
import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:nostr_mail/nostr_mail.dart';
import 'package:nmail_core/utils/format_date.dart';
import 'package:nmail_core/views/inbox/widgets/attachments_chips_view.dart';
import 'package:nmail_core/views/inbox/widgets/unread_indicator.dart';

import '../../../controllers/auth_controller.dart';
import '../../../controllers/email_delivery_controller.dart';
import '../../../controllers/inbox_controller.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/models/email_person.dart';
import 'package:nmail_core/models/mailbox.dart';
import 'package:nmail_core/utils/email_delivery_summary.dart';
import 'package:nmail_core/utils/email_person_utils.dart';
import 'package:nmail_core/utils/get_attachements.dart';
import 'package:nmail_core/utils/mailbox_title.dart';
import 'package:nmail_core/utils/nostr_utils.dart';
import 'package:nmail_core/utils/responsive_helper.dart';
import 'package:nmail_core/utils/run_sender_verdict.dart';
import 'package:nmail_core/views/email/widgets/bridged_person_avatar.dart';
import 'package:nmail_core/views/inbox/widgets/delete_permanently_dialog.dart';
import 'package:nmail_core/views/inbox/widgets/delivery_status_line.dart';
import 'package:nmail_core/views/inbox/widgets/email_move_to_submenu.dart';
import 'package:nmail_core/views/inbox/widgets/email_tags_submenu.dart';
import 'package:nmail_core/views/shared/layout_constants.dart';
import '../../../widgets/closes_menu_on_back.dart';
import '../../../widgets/controller_builder.dart';
import '../../../widgets/folder_chip.dart';
import '../../../widgets/overflow_tooltip_text.dart';
import '../../../widgets/search_match_text.dart';
import '../../../widgets/selectable_avatar.dart';
import '../../../widgets/tag_chips.dart';

class EmailTile extends StatelessWidget {
  final EmailSummary email;
  final VoidCallback onTap;
  final bool isSelected;

  /// Shown in the reading pane beside the list.
  final bool isOpen;

  /// Sender, subject and preview on lines of their own whatever the window
  /// width, for a list narrowed by a reading pane.
  final bool isStacked;

  /// The search that found this row, empty outside one.
  final String searchQuery;
  final VoidCallback? onToggleSelect;

  /// Selects everything between the last toggled row and this one. Wired to
  /// shift-click on wide layouts.
  final VoidCallback? onExtendSelect;
  final VoidCallback? onReply;
  final VoidCallback? onForward;
  final VoidCallback? onDelete;
  final VoidCallback? onArchive;
  final VoidCallback? onRestore;
  final VoidCallback? onMoveTo;
  final VoidCallback? onTag;
  final ValueChanged<SenderVerdict>? onSenderVerdict;

  const EmailTile({
    super.key,
    required this.email,
    required this.onTap,
    this.isSelected = false,
    this.isOpen = false,
    this.isStacked = false,
    this.searchQuery = '',
    this.onToggleSelect,
    this.onExtendSelect,
    this.onReply,
    this.onForward,
    this.onDelete,
    this.onArchive,
    this.onRestore,
    this.onMoveTo,
    this.onTag,
    this.onSenderVerdict,
  });

  bool get _extendRequested =>
      onExtendSelect != null && HardwareKeyboard.instance.isShiftPressed;

  VoidCallback? get _onSelectTap {
    if (onToggleSelect == null) return null;
    return () => _extendRequested ? onExtendSelect!() : onToggleSelect!();
  }

  /// Check if I am the sender of this email
  bool get _isSentByMe {
    final myPubkey = GetIt.I<AuthController>().publicKey;
    return email.senderPubkey == myPubkey;
  }

  /// Get the address to display (to for sent emails, from for received).
  MailAddress get _displayAddress {
    if (_isSentByMe) {
      return email.to.firstOrNull ?? MailAddress(null, '');
    } else {
      return MailAddress(email.fromName, email.from);
    }
  }

  /// Addresses shown in the tile. Sent emails show recipients, received emails
  /// show the sender.
  List<MailAddress> get _displayAddresses {
    if (!_isSentByMe) return [_displayAddress];

    return [...email.to, ...email.cc, ...email.bcc];
  }

  /// Pubkey of the contact (other side of the conversation) when they
  /// are a nostr identity. Empty for legacy (SMTP) contacts.
  ///
  /// - Received: gift-wrap sender, only when not bridged. A bridged
  ///   received email has a legacy contact in the MIME From header.
  /// - Sent: derived from the To.first address itself (`<npub>@nostr`).
  ///   `isBridged` is ignored: delivery is per-recipient (one rumor per
  ///   target pubkey), so the displayed recipient's address is what
  ///   determines whether the avatar is nostr or legacy, not the
  ///   global flag.
  String get _otherSidePubkey {
    if (!_isSentByMe) {
      return email.isBridged ? '' : email.senderPubkey;
    }
    final to = email.to.firstOrNull;
    if (to == null) return '';
    return extractPubkeyFromAddress(to.email) ?? '';
  }

  EmailPerson get _otherSidePerson => _otherSidePubkey.isNotEmpty
      ? EmailPerson.nostr(_otherSidePubkey)
      : EmailPerson.email(_displayAddress, bridgePubkey: _bridgePubkey);

  /// Pubkey of the bridge that relayed this email, when known. Only
  /// available for received bridged emails (gift-wrap sender = bridge).
  /// Outgoing bridged emails don't persist the bridge locally.
  String get _bridgePubkey {
    if (_isSentByMe) return '';
    return email.isBridged ? email.senderPubkey : '';
  }

  /// Number of additional recipients beyond the one whose avatar is shown.
  /// Only meaningful for sent emails (in inbox, you are the sole recipient
  /// of your gift-wrap copy, even if cc/bcc were used).
  int get _extraRecipientCount {
    if (!_isSentByMe) return 0;
    final total = _displayAddresses.length;
    return total > 1 ? total - 1 : 0;
  }

  /// Unread only shows where it means something: not in sent, trash or
  /// archive.
  bool get isUnread {
    final controller = GetIt.I<InboxController>();
    if (!controller.currentMailbox.showsUnread) return false;
    return !controller.isEmailRead(email.id);
  }

  /// The tag being browsed goes without saying on its own rows.
  String? get _browsedTagId =>
      switch (GetIt.I<InboxController>().currentMailbox) {
        TagMailbox(:final id) => id,
        _ => null,
      };

  List<String> get _visibleTagIds {
    final browsed = _browsedTagId;
    return [
      for (final id in email.tags)
        if (id != browsed) id,
    ];
  }

  EmailPerson _personForAddress(MailAddress address) {
    final pubkey = extractPubkeyFromAddress(address.email);
    return pubkey != null
        ? EmailPerson.nostr(pubkey)
        : EmailPerson.email(address);
  }

  List<EmailPerson> get _displayPersons => _isSentByMe
      ? _displayAddresses.map(_personForAddress).toList()
      : [_otherSidePerson];

  // Read under the tile's listener on each person, so the name updates in
  // place once metadata loads or the contact changes.
  String get _displayName => _displayPersons.map(emailPersonName).join(', ');

  Widget _buildDisplayNameText(TextStyle style) =>
      OverflowTooltipText(_displayName, style: style);

  String _subject(AppLocalizations l) {
    if (email.subject.isNotEmpty) return email.subject;
    return email.isDownloaded ? l.emailNoSubject : l.emailNotDownloaded;
  }

  /// A held-back email says so here when its subject took the title.
  String _preview(AppLocalizations l) {
    if (email.isDownloaded) return email.preview;
    final size = email.blobSize;
    final formatted = size == null ? null : formatFileSize(size, l);
    if (email.subject.isEmpty) return formatted ?? '';
    return formatted == null
        ? l.emailNotDownloaded
        : l.emailNotDownloadedSized(formatted);
  }

  /// A search spans every folder, so its rows name theirs.
  Mailbox? get _folder =>
      searchQuery.isEmpty ? null : Mailbox.ofFolder(email.folder);

  // The placeholders standing in for a missing subject or body are not what
  // the search read.
  Widget _subjectText(AppLocalizations l, TextStyle style) => SearchMatchText(
    _subject(l),
    query: email.subject.isEmpty ? '' : searchQuery,
    style: style,
  );

  Widget _previewText(AppLocalizations l, TextStyle style) => SearchMatchText(
    _preview(l),
    query: email.isDownloaded ? searchQuery : '',
    style: style,
  );

  /// The row as one sentence, for screen readers. The visual tile spreads the
  /// same facts over an avatar, a dot, four text runs and a chip, none of
  /// which announce their role on their own.
  String _semanticsLabel(
    BuildContext context,
    EmailDeliveryController? delivery,
  ) {
    final l = AppLocalizations.of(context);
    final attachmentCount = email.attachmentRefs.length;

    return [
      if (isUnread) l.emailUnread,
      _displayName,
      _subject(l),
      _preview(l),
      formatDate(context, email.date),
      ?_folder?.title(l),
      if (attachmentCount > 0) l.emailAttachmentCount(attachmentCount),
      if (delivery != null) ?emailDeliverySummary(l, delivery),
    ].where((part) => part.isNotEmpty).join(', ');
  }

  VoidCallback? _verdict(SenderVerdict verdict) {
    final onSenderVerdict = this.onSenderVerdict;
    if (onSenderVerdict == null) return null;
    return () => onSenderVerdict(verdict);
  }

  /// What a swipe to the right does in [mailbox]. Trash only swipes to
  /// delete.
  ({IconData icon, Color color, String label, VoidCallback? action})?
  _swipeRight(AppLocalizations l, Mailbox mailbox) {
    if (mailbox.isTrash) return null;
    if (mailbox.isRequests || mailbox.isSpam) {
      return (
        icon: Icons.how_to_reg,
        color: Colors.green,
        label: mailbox.isRequests ? l.senderAccept : l.senderUnblock,
        action: _verdict(SenderVerdict.allow),
      );
    }
    if (mailbox.isArchive) {
      return (
        icon: Icons.inbox,
        color: Colors.blue,
        label: l.emailUnarchive,
        action: onRestore,
      );
    }
    return (
      icon: Icons.archive,
      color: Colors.green,
      label: l.emailArchive,
      action: onArchive,
    );
  }

  /// Screen-reader equivalents of the swipe gestures and of the avatar's
  /// selection tap, which [Semantics.excludeSemantics] would otherwise leave
  /// unreachable. Trash, which has no swipe to the right, offers restore.
  Map<CustomSemanticsAction, VoidCallback> _semanticsActions(
    AppLocalizations l,
    Mailbox mailbox,
  ) {
    final swipeRight = _swipeRight(l, mailbox);
    return {
      CustomSemanticsAction(label: l.emailSelectRow): ?onToggleSelect,
      if (swipeRight == null)
        CustomSemanticsAction(label: l.emailRestore): ?onRestore
      else
        CustomSemanticsAction(label: swipeRight.label): ?swipeRight.action,
      CustomSemanticsAction(
        label: mailbox.isTrash ? l.emailDeletePermanently : l.emailMoveToTrash,
      ): ?onDelete,
    };
  }

  @override
  Widget build(BuildContext context) {
    if (!_isSentByMe) return _buildRow(context, null);
    return ControllerBuilder(
      key: ValueKey(email.id),
      create: () => EmailDeliveryController(emailId: email.id),
      builder: _buildRow,
    );
  }

  Widget _buildRow(BuildContext context, EmailDeliveryController? delivery) {
    final l = AppLocalizations.of(context);
    final isWide = !isStacked && ResponsiveHelper.isDesktop(context);
    final mailbox = GetIt.I<InboxController>().currentMailbox;
    final swipeRight = _swipeRight(l, mailbox);
    final colorScheme = Theme.of(context).colorScheme;

    return ListenableBuilder(
      listenable: Listenable.merge([
        GetIt.I<AuthController>().activePubkey,
        ..._displayPersons.map(emailPersonNameListenable),
      ]),
      builder: (context, _) => Semantics(
        label: _semanticsLabel(context, delivery),
        button: true,
        selected: isSelected,
        excludeSemantics: true,
        // Without it, the web engine turns a click anywhere on the row into
        // this node's tap, and the avatar never gets its own.
        hitTestBehavior: SemanticsHitTestBehavior.transparent,
        onTap: onTap,
        onLongPress: onToggleSelect,
        customSemanticsActions: _semanticsActions(l, mailbox),
        child: Dismissible(
          key: ValueKey(email.id),
          direction: swipeRight == null
              ? DismissDirection.endToStart
              : DismissDirection.horizontal,
          background: Container(
            color: swipeRight?.color,
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.only(left: 16),
            child: swipeRight == null
                ? null
                : Icon(swipeRight.icon, color: Colors.white),
          ),
          secondaryBackground: Container(
            color: colorScheme.error,
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 16),
            child: Icon(Icons.delete, color: colorScheme.onError),
          ),
          onDismissed: (direction) {
            if (direction == DismissDirection.startToEnd) {
              swipeRight?.action?.call();
            } else if (direction == DismissDirection.endToStart) {
              onDelete?.call();
            }
          },
          // A theme rather than the anchor's style, so submenus share it.
          child: MenuTheme(
            data: MenuThemeData(
              style: MenuStyle(
                elevation: const WidgetStatePropertyAll(0),
                shape: WidgetStatePropertyAll(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                      LayoutConstants.borderRadius,
                    ),
                    side: BorderSide(color: colorScheme.outlineVariant),
                  ),
                ),
              ),
            ),
            child: MenuAnchor(
              menuChildren: [
                for (final (i, action) in _offeredActions(
                  context,
                  mailbox,
                ).indexed) ...[
                  if (action.startsGroup && i > 0) const Divider(height: 1),
                  action.submenu ??
                      MenuItemButton(
                        leadingIcon: Icon(
                          action.icon,
                          color: _colorOf(action, colorScheme),
                        ),
                        onPressed: action.onPressed,
                        child: Text(
                          action.label,
                          style: TextStyle(
                            color: _colorOf(action, colorScheme),
                          ),
                        ),
                      ),
                ],
              ],
              builder: (context, menuController, child) => ClosesMenuOnBack(
                child: GestureDetector(
                  onSecondaryTapUp: (details) =>
                      menuController.open(position: details.localPosition),
                  onLongPressStart: (details) =>
                      menuController.open(position: details.localPosition),
                  child: child,
                ),
              ),
              // Paints the selected color under the list's stretch overscroll
              // shader, which skips the scaffold's Material.
              child: Material(
                type: MaterialType.transparency,
                child: isWide
                    ? _buildCompactTile(context, colorScheme, delivery)
                    : _buildDefaultTile(context, delivery),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// The context menu of a row in [mailbox], grouped as dividers show them.
  /// On a row of a multiple selection, it acts on the whole selection, as the
  /// selection bar does.
  List<_MenuAction> _menuActions(BuildContext context, Mailbox mailbox) {
    final l = AppLocalizations.of(context);
    final inbox = GetIt.I<InboxController>();
    final ofSelection = isSelected && inbox.selectedIds.length > 1;
    final targets = ofSelection ? inbox.selectedEmails : [email];

    // An action the list does not wire stays off for a selection too.
    VoidCallback? pick(VoidCallback? own, VoidCallback forSelection) =>
        ofSelection && own != null ? forSelection : own;
    VoidCallback? verdict(SenderVerdict verdict) => pick(
      _verdict(verdict),
      () => runSenderVerdict(
        context,
        () => inbox.setSelectedSendersVerdict(verdict),
      ),
    );

    final readToggle = !mailbox.showsUnread
        ? null
        : targets.any((e) => !inbox.isEmailRead(e.id))
        ? _MenuAction(
            Icons.mark_email_read_outlined,
            l.emailMarkAsRead,
            pick(() => inbox.markAsRead(email.id), inbox.markSelectedAsRead),
            startsGroup: true,
          )
        : _MenuAction(
            Icons.mark_email_unread_outlined,
            l.emailMarkAsUnread,
            pick(
              () => inbox.markAsUnread(email.id),
              inbox.markSelectedAsUnread,
            ),
            startsGroup: true,
          );
    // The account's own mail is never routed by a verdict.
    final me = GetIt.I<AuthController>().publicKey;
    final block = targets.any((e) => e.senderPubkey != me)
        ? _MenuAction(Icons.block, l.senderBlock, verdict(SenderVerdict.block))
        : null;
    final moveToTrash = _MenuAction(
      Icons.delete_outline,
      l.emailMoveToTrash,
      pick(onDelete, inbox.deleteSelected),
    );

    if (mailbox.isTrash) {
      return [
        _MenuAction(
          Icons.restore_from_trash_outlined,
          l.emailRestore,
          pick(onRestore, inbox.restoreSelected),
        ),
        ?block,
        _MenuAction(
          Icons.delete_forever_outlined,
          l.emailDeletePermanently,
          pick(
            onDelete,
            () => DeletePermanentlyDialog.confirmAndDelete(
              context,
              title: l.emailDeletePermanentlyTitle,
              message: l.inboxDeleteSelectedMessage(targets.length),
              confirmLabel: l.actionDelete,
              delete: inbox.deleteSelected,
            ),
          ),
          isDestructive: true,
        ),
      ];
    }
    if (mailbox.isRequests) {
      return [
        _MenuAction(
          Icons.how_to_reg_outlined,
          l.senderAccept,
          verdict(SenderVerdict.allow),
        ),
        _MenuAction(Icons.block, l.senderBlock, verdict(SenderVerdict.block)),
        _MenuAction(
          Icons.reply_outlined,
          l.emailReply,
          ofSelection || !email.isDownloaded ? null : onReply,
          startsGroup: true,
        ),
        _MenuAction(
          Icons.forward_outlined,
          l.emailForward,
          ofSelection || !email.isDownloaded ? null : onForward,
        ),
        ?readToggle,
        moveToTrash,
      ];
    }
    if (mailbox.isSpam) {
      return [
        _MenuAction(
          Icons.how_to_reg_outlined,
          l.senderUnblock,
          verdict(SenderVerdict.allow),
        ),
        moveToTrash,
      ];
    }
    return [
      _MenuAction(
        Icons.reply_outlined,
        l.emailReply,
        ofSelection || !email.isDownloaded ? null : onReply,
      ),
      _MenuAction(
        Icons.forward_outlined,
        l.emailForward,
        ofSelection || !email.isDownloaded ? null : onForward,
      ),
      if (mailbox.isArchive)
        _MenuAction(
          Icons.unarchive_outlined,
          l.emailUnarchive,
          pick(onRestore, inbox.restoreSelected),
          startsGroup: true,
        )
      else
        _MenuAction(
          Icons.archive_outlined,
          l.emailArchive,
          pick(onArchive, inbox.archiveSelected),
          startsGroup: true,
        ),
      _MenuAction(
        Icons.drive_file_move_outlined,
        l.mailboxMoveTo,
        onMoveTo,
        submenu: EmailMoveToSubmenu(
          onMove: ofSelection
              ? inbox.moveSelectedTo
              : (folder) => inbox.moveTo([email.id], folder),
          actionContext: context,
        ),
      ),
      _MenuAction(
        Icons.label_outline,
        l.mailboxTags,
        onTag,
        submenu: EmailTagsSubmenu(emails: targets, actionContext: context),
      ),
      ?readToggle,
      ?block,
      moveToTrash,
    ];
  }

  /// A list that wires no callback for an action does not offer it.
  List<_MenuAction> _offeredActions(BuildContext context, Mailbox mailbox) => [
    for (final action in _menuActions(context, mailbox))
      if (action.onPressed != null) action,
  ];

  Color? _colorOf(_MenuAction action, ColorScheme colorScheme) =>
      action.isDestructive ? colorScheme.error : null;

  Widget _buildCompactTile(
    BuildContext context,
    ColorScheme colorScheme,
    EmailDeliveryController? delivery,
  ) {
    final l = AppLocalizations.of(context);
    final isUnread = this.isUnread;
    final preview = _preview(l);
    final attachments = email.attachmentRefs;
    final tagIds = _visibleTagIds;
    final folder = _folder;

    return InkWell(
      // InkWell defaults to adaptiveClickable, an arrow off the web, while
      // ListTile always resolves to the hand: without this the cursor would
      // change with the layout.
      mouseCursor: WidgetStateMouseCursor.clickable,
      onTap: () {
        if (_extendRequested) {
          onExtendSelect!();
          return;
        }
        onTap();
      },
      child: Container(
        color: isSelected
            ? colorScheme.primaryContainer.withValues(alpha: 0.3)
            : null,
        // The separator belongs to the row: as its own widget it left a strip
        // the row's cursor and taps never reached. Painted in the foreground
        // so it costs no height.
        foregroundDecoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: colorScheme.outlineVariant)),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        child: Row(
          children: [
            SizedBox(
              width: 200,
              child: Row(
                children: [
                  SelectableAvatar(
                    id: email.id,
                    hoveredId: GetIt.I<InboxController>().hoveredEmailId,
                    avatar: _buildAvatar(context, compact: true),
                    radius: 14,
                    isSelected: isSelected,
                    onToggle: _onSelectTap,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildDisplayNameText(
                      const TextStyle(fontWeight: FontWeight.w500),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      if (isUnread) ...[
                        UnreadIndicator(),
                        const SizedBox(width: 8),
                      ],
                      if (folder != null) ...[
                        FolderChip(mailbox: folder),
                        const SizedBox(width: 8),
                      ],
                      if (tagIds.isNotEmpty) ...[
                        TagChips(tagIds: tagIds, maxVisible: 2),
                        const SizedBox(width: 8),
                      ],
                      Flexible(
                        flex: 2,
                        child: _subjectText(
                          l,
                          TextStyle(
                            fontWeight: isUnread
                                ? FontWeight.w700
                                : FontWeight.w500,
                          ),
                        ),
                      ),
                      if (preview.isNotEmpty) ...[
                        const SizedBox(width: 8),
                        Text(
                          '—',
                          style: TextStyle(color: colorScheme.onSurfaceVariant),
                        ),
                        const SizedBox(width: 8),
                        Flexible(
                          flex: 3,
                          child: _previewText(
                            l,
                            TextStyle(color: colorScheme.onSurfaceVariant),
                          ),
                        ),
                      ],
                    ],
                  ),
                  if (delivery != null) DeliveryStatusLine(delivery: delivery),
                  if (attachments.isNotEmpty) ...[
                    AttachmentsChipsView(attachments: attachments),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 16),
            Text(
              formatDate(context, email.date),
              style: TextStyle(
                color: colorScheme.onSurfaceVariant,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDefaultTile(
    BuildContext context,
    EmailDeliveryController? delivery,
  ) {
    final l = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final isUnread = this.isUnread;
    final attachments = email.attachmentRefs;
    final controller = GetIt.I<InboxController>();
    final isSelectionMode = controller.hasSelection;
    final hasPreview = _preview(l).isNotEmpty;
    final tagIds = _visibleTagIds;
    final folder = _folder;
    final hasDeliveryLine =
        delivery != null && emailDeliverySummary(l, delivery) != null;

    return Container(
      // See the compact tile: the separator is painted over the row's own
      // bottom edge so it leaves no strip outside it.
      foregroundDecoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: colorScheme.outlineVariant)),
      ),
      child: ListTile(
        selected: isSelected,
        selectedColor: colorScheme.onSurface,
        selectedTileColor: colorScheme.primaryContainer.withValues(alpha: 0.3),
        tileColor: isOpen ? colorScheme.secondaryContainer : null,
        onTap: () {
          if (_extendRequested) {
            onExtendSelect!();
          } else if (isSelectionMode) {
            // In selection mode, toggle selection instead of opening email
            onToggleSelect?.call();
          } else {
            // Normal mode, open email
            onTap();
          }
        },
        onLongPress: () {
          // Long press to enter selection mode
          onToggleSelect?.call();
        },
        leading: SelectableAvatar(
          id: email.id,
          hoveredId: controller.hoveredEmailId,
          avatar: _buildAvatar(context),
          isSelected: isSelected,
          onToggle: _onSelectTap,
        ),
        title: Row(
          children: [
            if (isUnread) ...[UnreadIndicator(), const SizedBox(width: 8)],
            Expanded(
              child: _buildDisplayNameText(
                TextStyle(
                  color: colorScheme.onSurfaceVariant,
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            if (folder != null) ...[
              const SizedBox(width: 8),
              FolderChip(mailbox: folder),
            ],
            const SizedBox(width: 8),
            Text(
              formatDate(context, email.date),
              style: TextStyle(
                color: colorScheme.onSurfaceVariant,
                fontSize: 11,
              ),
            ),
          ],
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _subjectText(
              l,
              TextStyle(
                color: colorScheme.onSurface,
                fontSize: 13,
                fontWeight: isUnread ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
            if (hasPreview) ...[
              const SizedBox(height: 2),
              _previewText(
                l,
                TextStyle(color: colorScheme.onSurfaceVariant, fontSize: 13),
              ),
            ],
            if (hasDeliveryLine) ...[
              const SizedBox(height: 2),
              DeliveryStatusLine(delivery: delivery),
            ],
            if (tagIds.isNotEmpty) ...[
              const SizedBox(height: 6),
              TagChips(tagIds: tagIds, maxVisible: 3),
            ],
            if (attachments.isNotEmpty) ...[
              const SizedBox(height: 8),
              AttachmentsChipsView(attachments: attachments),
            ],
          ],
        ),
        isThreeLine:
            hasPreview ||
            hasDeliveryLine ||
            attachments.isNotEmpty ||
            tagIds.isNotEmpty,
      ),
    );
  }

  Widget _buildAvatar(BuildContext context, {bool compact = false}) {
    final colorScheme = Theme.of(context).colorScheme;
    final l = AppLocalizations.of(context);
    final radius = compact ? 14.0 : 20.0;

    // Main avatar: nostr identity if the contact is one, else the
    // legacy MIME address. Decided per-address, not from isBridged.
    final baseAvatar = BridgedPersonAvatar(
      person: _otherSidePerson,
      radius: radius,
    );

    final extra = _extraRecipientCount;
    if (extra == 0) return baseAvatar;

    return Semantics(
      label: l.emailExtraRecipients(extra),
      container: true,
      child: Badge(
        label: ExcludeSemantics(child: Text('+$extra')),
        backgroundColor: colorScheme.primaryContainer,
        textColor: colorScheme.onPrimaryContainer,
        child: baseAvatar,
      ),
    );
  }
}

class _MenuAction {
  final IconData icon;
  final String label;
  final VoidCallback? onPressed;
  final bool isDestructive;

  /// Draws a divider above, opening a new group.
  final bool startsGroup;

  /// Replaces the item in the right-click menu.
  final Widget? submenu;

  const _MenuAction(
    this.icon,
    this.label,
    this.onPressed, {
    this.isDestructive = false,
    this.startsGroup = false,
    this.submenu,
  });
}
