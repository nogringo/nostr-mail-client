import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import 'package:nmail_core/controllers/auth_controller.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/utils/metadata_extensions.dart';
import 'package:nmail_core/widgets/nostr_avatar.dart';
import 'account_email_copy_button.dart';

class AccountMenuHeader extends StatelessWidget {
  const AccountMenuHeader({
    super.key,
    required this.onEditProfile,
    this.nameStyle,
  });

  final VoidCallback onEditProfile;
  final TextStyle? nameStyle;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final auth = GetIt.I<AuthController>();
    final textTheme = Theme.of(context).textTheme;

    return ListenableBuilder(
      listenable: Listenable.merge([
        auth.userMetadata,
        auth.activePubkey,
        auth.needsRelayListSetup,
      ]),
      builder: (context, _) {
        final metadata = auth.userMetadata.value;
        final pubkey = auth.currentPubkey!;

        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              NostrAvatar(pubkey: pubkey, metadata: metadata, radius: 32),
              const SizedBox(height: 12),
              Text(
                metadata?.getBestName() ?? getAnonName(pubkey),
                style: nameStyle ?? textTheme.titleMedium,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              AccountEmailCopyButton(),
              // Publishing a profile needs the relay list this account lacks.
              if (!auth.needsRelayListSetup.value) ...[
                const SizedBox(height: 4),
                FilledButton.tonalIcon(
                  onPressed: onEditProfile,
                  icon: const Icon(Icons.edit_outlined),
                  label: Text(l.inboxEditProfile),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}
