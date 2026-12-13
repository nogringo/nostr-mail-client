import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import 'package:nmail_core/controllers/auth_controller.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/models/email_person.dart';
import 'package:nmail_core/models/recipient.dart';
import 'package:nmail_core/services/metadata_service.dart';
import 'package:nmail_core/utils/email_person_utils.dart';
import 'package:nmail_core/utils/language_tags.dart';

/// Names, under the chips of one address field, the NIP-24 languages of the
/// recipients who share none with the sender.
class RecipientLanguagesText extends StatelessWidget {
  const RecipientLanguagesText({super.key, required this.recipients});

  final List<Recipient> recipients;

  @override
  Widget build(BuildContext context) {
    final pubkeys = {
      for (final r in recipients)
        if (r.isNostr) ?r.pubkey,
    };
    final metadata = GetIt.I<MetadataService>();
    final userMetadata = GetIt.I<AuthController>().userMetadata;

    return ListenableBuilder(
      listenable: Listenable.merge([
        userMetadata,
        for (final pubkey in pubkeys) metadata.of(pubkey),
      ]),
      builder: (context, _) {
        final l = AppLocalizations.of(context);
        final myLanguages = [
          ...parseLanguages(userMetadata.value?.getCustomField('languages')),
          ?localeLanguageTag(Localizations.localeOf(context)),
        ];
        final lines = [
          for (final pubkey in pubkeys)
            if (foreignLanguageNames(
                  parseLanguages(
                    metadata.of(pubkey).value?.getCustomField('languages'),
                  ),
                  myLanguages,
                )
                case final names when names.isNotEmpty)
              l.composeRecipientLanguages(
                emailPersonName(EmailPerson.nostr(pubkey)),
                names.join(', '),
              ),
        ];
        if (lines.isEmpty) return const SizedBox.shrink();

        final theme = Theme.of(context);
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final line in lines)
                Text(
                  line,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
