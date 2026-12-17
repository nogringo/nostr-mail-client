import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import 'package:nmail_core/controllers/community_themes_controller.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/utils/responsive_helper.dart';

/// Says whether the grid hides the images of people the user does not follow,
/// and shows or hides them all.
class CommunityThemesUnfollowedNotice extends StatelessWidget {
  const CommunityThemesUnfollowedNotice({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final controller = GetIt.I<CommunityThemesController>();
    final isWide = ResponsiveHelper.isNotMobile(context);

    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final themes = controller
            .visibleThemes(filterByImage: isWide)
            .where(controller.hasUnfollowedImage);
        if (themes.isEmpty) return const SizedBox.shrink();
        final hidesAny = themes.any(controller.isHidden);

        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 8, 0),
          child: Row(
            spacing: 8,
            children: [
              Icon(
                hidesAny ? Icons.hide_image_outlined : Icons.image_outlined,
                size: 18,
                color: colorScheme.onSurfaceVariant,
              ),
              Expanded(
                child: Text(
                  hidesAny
                      ? l.communityThemesUnfollowedNotice
                      : l.communityThemesUnfollowedShownNotice,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
              TextButton(
                onPressed: hidesAny
                    ? controller.showUnfollowedImages
                    : controller.hideUnfollowedImages,
                child: Text(
                  hidesAny
                      ? l.communityThemesShowAll
                      : l.communityThemesHideAll,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
