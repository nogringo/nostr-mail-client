import 'package:flutter/material.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/models/email_person.dart';
import 'package:nmail_core/utils/format_date_time.dart';
import 'package:nmail_core/views/email/widgets/bridged_person_avatar.dart';
import 'package:nmail_core/views/email/widgets/person_name.dart';

class SenderRowView extends StatelessWidget {
  final EmailPerson sender;
  final DateTime? date;
  final int recipientCount;
  final bool showRecipients;

  /// Null hides the recipients toggle.
  final VoidCallback? onToggleRecipients;

  const SenderRowView({
    super.key,
    required this.sender,
    required this.date,
    required this.recipientCount,
    required this.showRecipients,
    required this.onToggleRecipients,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final date = this.date;

    return Row(
      children: [
        BridgedPersonAvatar(person: sender, radius: 24),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PersonName(
                person: sender,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 2),
              Row(
                children: [
                  if (date != null)
                    Text(
                      formatDateTime(context, date),
                      style: TextStyle(
                        color: colorScheme.onSurfaceVariant,
                        fontSize: 13,
                      ),
                    ),
                  if (onToggleRecipients != null) ...[
                    if (date != null) const SizedBox(width: 12),
                    IconButton(
                      onPressed: onToggleRecipients,
                      icon: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            showRecipients
                                ? Icons.expand_less
                                : Icons.expand_more,
                            size: 18,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '$recipientCount',
                            style: const TextStyle(fontSize: 13),
                          ),
                        ],
                      ),
                      tooltip: l.emailShowRecipients,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      constraints: const BoxConstraints(),
                      style: IconButton.styleFrom(
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
