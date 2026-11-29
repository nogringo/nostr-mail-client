import 'package:flutter/material.dart';

import 'package:nmail_core/l10n/generated/app_localizations.dart';

/// Pops `true` when the email may go out as a public event.
class PublicSendDialog extends StatelessWidget {
  const PublicSendDialog({super.key, required this.isScheduled});

  final bool isScheduled;

  static Future<bool> show(
    BuildContext context, {
    required bool isScheduled,
  }) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => PublicSendDialog(isScheduled: isScheduled),
    );
    return confirmed ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);

    return AlertDialog(
      title: Text(l.composePublicSendTitle),
      content: Text(l.composePublicSendMessage),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text(l.actionCancel),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, true),
          child: Text(
            isScheduled ? l.composeScheduleAsPublic : l.composeSendAsPublic,
          ),
        ),
      ],
    );
  }
}
