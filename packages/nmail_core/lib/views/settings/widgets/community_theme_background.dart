import 'package:flutter/material.dart';

import 'package:nmail_core/utils/author_image.dart';
import 'package:nmail_core/widgets/background_image.dart';

/// The background image of a community theme in a miniature, decoded [width]
/// pixels wide when it covers the window.
class CommunityThemeBackground extends StatelessWidget {
  const CommunityThemeBackground({
    super.key,
    required this.url,
    required this.author,
    required this.tiled,
    required this.width,
  });

  final String url;
  final String author;
  final bool tiled;
  final int width;

  @override
  Widget build(BuildContext context) {
    final image = AuthorImage(url, author: author);
    return BackgroundImage(
      // Shrunk, a tile would repeat more often than in the app.
      image: tiled ? image : ResizeImage(image, width: width),
      tiled: tiled,
      miniature: true,
      errorBuilder: (_, _, _) => const SizedBox.shrink(),
    );
  }
}
