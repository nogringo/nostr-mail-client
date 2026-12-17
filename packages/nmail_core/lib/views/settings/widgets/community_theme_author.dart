import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:ndk/ndk.dart';

import 'package:nmail_core/controllers/community_theme_controller.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/models/community_theme.dart';
import 'package:nmail_core/services/metadata_service.dart';
import 'package:nmail_core/utils/metadata_extensions.dart';
import 'package:nmail_core/widgets/nostr_avatar.dart';

class CommunityThemeAuthor extends StatelessWidget {
  const CommunityThemeAuthor({super.key, required this.theme});

  final CommunityTheme theme;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final controller = GetIt.I<CommunityThemeController>();
    final author = GetIt.I<MetadataService>().of(theme.pubkey);
    final npub = Nip19.encodePubKey(theme.pubkey);

    return ListenableBuilder(
      listenable: Listenable.merge([author, controller]),
      builder: (context, _) => Row(
        spacing: 8,
        children: [
          NostrAvatar(pubkey: theme.pubkey, radius: 12),
          Flexible(
            child: Text(
              l.communityThemeByAuthor(
                author.value?.getBestName() ?? getAnonName(theme.pubkey),
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          IconButton(
            tooltip: l.inboxCopyNpub,
            visualDensity: VisualDensity.compact,
            iconSize: 18,
            color: colorScheme.onSurfaceVariant,
            onPressed: () => controller.copy(npub),
            icon: Icon(
              controller.copied == npub ? Icons.check : Icons.copy_outlined,
            ),
          ),
        ],
      ),
    );
  }
}
