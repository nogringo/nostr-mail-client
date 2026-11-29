import 'package:flutter/material.dart';
import 'package:nmail_core/controllers/compose_controller.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/models/send_mode.dart';

class SendModeMenuItem extends StatelessWidget {
  const SendModeMenuItem({
    super.key,
    required this.controller,
    required this.mode,
  });

  final ComposeController controller;
  final SendMode mode;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isScheduled = controller.scheduledAt != null;
    final (icon, label, description) = switch (mode) {
      SendMode.normal => (
        Icons.lock,
        isScheduled ? l.composeScheduleAsDeniable : l.composeSendAsDeniable,
        l.composeModePrivateDeniableDescription,
      ),
      SendMode.signed => (
        Icons.draw,
        isScheduled ? l.composeScheduleAsSigned : l.composeSendAsSigned,
        l.composeModePrivateSignedDescription,
      ),
      SendMode.public => (
        Icons.public,
        isScheduled ? l.composeScheduleAsPublic : l.composeSendAsPublic,
        l.composeModePublicDescription,
      ),
    };

    return MenuItemButton(
      leadingIcon: Icon(icon),
      onPressed: () => controller.firstSend(mode: mode),
      // Menu items never wrap on their own: cap the width so descriptions do.
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 280),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(label),
              Text(
                description,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
