import 'package:flutter/material.dart';

import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/models/community_theme.dart';

/// Shown over a theme whose background image is hidden, by its NIP-36 content
/// warning or because the user does not follow its author.
class CommunityThemeWarning extends StatelessWidget {
  const CommunityThemeWarning({
    super.key,
    required this.theme,
    required this.onShow,
  });

  final CommunityTheme theme;
  final VoidCallback onShow;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final label = switch (theme.contentWarning) {
      null => l.communityThemesUnfollowedImage,
      '' => l.communityThemesSensitive,
      final reason => reason,
    };

    return Center(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: textTheme.labelLarge?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              TextButton.icon(
                onPressed: onShow,
                icon: const Icon(Icons.visibility_outlined),
                label: Text(l.communityThemesShow),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
