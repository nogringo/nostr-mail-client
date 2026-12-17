import 'package:flutter/material.dart';

import 'package:nmail_core/widgets/background_image.dart';

/// The background image of a community theme in a miniature, decoded [width]
/// pixels wide when it covers the window.
class CommunityThemeBackground extends StatelessWidget {
  const CommunityThemeBackground({
    super.key,
    required this.url,
    required this.tiled,
    required this.width,
  });

  final String url;
  final bool tiled;
  final int width;

  @override
  Widget build(BuildContext context) {
    return BackgroundImage(
      // Shrunk, a tile would repeat more often than in the app.
      image: tiled
          ? NetworkImage(url)
          : ResizeImage(NetworkImage(url), width: width),
      tiled: tiled,
      miniature: true,
      errorBuilder: (_, _, _) => const SizedBox.shrink(),
    );
  }
}
