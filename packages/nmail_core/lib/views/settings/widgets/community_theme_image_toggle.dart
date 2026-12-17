import 'package:flutter/material.dart';

import 'package:nmail_core/l10n/generated/app_localizations.dart';

/// Shows or hides the background image of a community theme.
class CommunityThemeImageToggle extends StatelessWidget {
  const CommunityThemeImageToggle({
    super.key,
    required this.isHidden,
    required this.onPressed,
  });

  final bool isHidden;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return IconButton.filledTonal(
      tooltip: isHidden
          ? l.communityThemesShowImage
          : l.communityThemesHideImage,
      onPressed: onPressed,
      icon: Icon(
        isHidden ? Icons.visibility_outlined : Icons.visibility_off_outlined,
      ),
    );
  }
}
