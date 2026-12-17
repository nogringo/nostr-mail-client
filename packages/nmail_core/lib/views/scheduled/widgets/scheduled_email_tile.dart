import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show HardwareKeyboard;
import 'package:nostr_mail/nostr_mail.dart';

import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/utils/email_person_utils.dart';
import 'package:nmail_core/utils/format_date.dart';
import 'package:nmail_core/utils/scheduled_email_extensions.dart';
import 'package:nmail_core/utils/responsive_helper.dart';
import 'package:nmail_core/views/shared/layout_constants.dart';
import 'scheduled_email_compact_tile.dart';
import 'scheduled_email_default_tile.dart';

/// A scheduled email rendered like a Sent email row: it is, after all, an
/// email that has not gone out yet. Mirrors [EmailTile]: a dense compact row
/// on desktop, a taller ListTile elsewhere, selection and cancellation working
/// the same way as the Sent list.
class ScheduledEmailTile extends StatelessWidget {
  final ScheduledEmail email;
  final DateTime now;
  final bool isSelected;
  final bool selectionMode;
  final VoidCallback onToggleSelect;

  /// Selects everything between the last toggled row and this one, on
  /// shift-click.
  final VoidCallback onExtendSelect;
  final VoidCallback onCancel;
  final VoidCallback onOpen;

  const ScheduledEmailTile({
    super.key,
    required this.email,
    required this.now,
    required this.isSelected,
    required this.selectionMode,
    required this.onToggleSelect,
    required this.onExtendSelect,
    required this.onCancel,
    required this.onOpen,
  });

  VoidCallback _unlessShift(VoidCallback action) =>
      () => HardwareKeyboard.instance.isShiftPressed
      ? onExtendSelect()
      : action();

  bool get _canCancel => email.canEdit;

  bool get _canEdit => email.canEdit;

  String _recipientName(BuildContext context) =>
      emailPersonName(email.firstRecipientPerson);

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;

    final subject = email.subject.trim().isEmpty
        ? l.emailNoSubject
        : email.subject;
    final recipientName = _recipientName(context);
    final sendTime = formatAbsoluteDateTime(context, email.scheduleAt);
    final status = email.displayStatus(now);

    final onToggleSelect = _unlessShift(this.onToggleSelect);
    final onOpen = _canEdit ? _unlessShift(this.onOpen) : null;
    final tile = ResponsiveHelper.isDesktop(context)
        ? ScheduledEmailCompactTile(
            email: email,
            subject: subject,
            recipientName: recipientName,
            sendTime: sendTime,
            status: status,
            isSelected: isSelected,
            selectionMode: selectionMode,
            onToggleSelect: onToggleSelect,
            onOpen: onOpen,
          )
        : ScheduledEmailDefaultTile(
            email: email,
            subject: subject,
            recipientName: recipientName,
            sendTime: sendTime,
            status: status,
            isSelected: isSelected,
            selectionMode: selectionMode,
            onToggleSelect: onToggleSelect,
            onOpen: onOpen,
          );

    return Dismissible(
      key: ValueKey(email.packageId),
      direction: _canCancel
          ? DismissDirection.endToStart
          : DismissDirection.none,
      background: Container(
        color: colorScheme.error,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 16),
        child: Icon(Icons.cancel_schedule_send, color: colorScheme.onError),
      ),
      onDismissed: (_) => onCancel(),
      child: GestureDetector(
        onSecondaryTapUp: (details) =>
            _showContextMenu(context, details.globalPosition),
        child: tile,
      ),
    );
  }

  /// Right-click (desktop) menu, mirroring EmailTile. Mobile uses long-press to
  /// select instead, so there is no bottom sheet here.
  void _showContextMenu(BuildContext context, Offset position) {
    if (!_canCancel) return;
    final l = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;

    showDialog(
      context: context,
      barrierColor: Colors.transparent,
      builder: (context) => Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(onTap: () => Navigator.of(context).pop()),
          ),
          Positioned(
            left: position.dx,
            top: position.dy,
            child: Material(
              color: colorScheme.surfaceContainer,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  LayoutConstants.borderRadius,
                ),
                side: BorderSide(color: colorScheme.outlineVariant),
              ),
              clipBehavior: Clip.antiAlias,
              child: IntrinsicWidth(
                child: MenuItemButton(
                  leadingIcon: Icon(
                    Icons.cancel_schedule_send,
                    color: colorScheme.error,
                  ),
                  onPressed: () {
                    Navigator.of(context).pop();
                    onCancel();
                  },
                  child: Text(
                    l.scheduledCancel,
                    style: TextStyle(color: colorScheme.error),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
