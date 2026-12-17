import 'package:flutter/material.dart';

/// A background [image] covering its box, or repeated at its own size from the
/// top left corner when [tiled], like CSS `background-repeat`.
class BackgroundImage extends StatelessWidget {
  const BackgroundImage({
    super.key,
    required this.image,
    this.tiled = false,
    this.miniature = false,
    this.errorBuilder,
  });

  /// The window a [miniature] stands for, which sets how small a tile is drawn.
  static const _windowWidth = 1280.0;

  final ImageProvider image;
  final bool tiled;

  /// Whether the box stands for a whole window, so a tile repeats as often as
  /// in the app.
  final bool miniature;
  final ImageErrorWidgetBuilder? errorBuilder;

  @override
  Widget build(BuildContext context) {
    final picture = Image(
      image: image,
      fit: tiled ? BoxFit.none : BoxFit.cover,
      alignment: tiled ? Alignment.topLeft : Alignment.center,
      repeat: tiled ? ImageRepeat.repeat : ImageRepeat.noRepeat,
      errorBuilder: errorBuilder,
    );
    if (!tiled || !miniature) return picture;

    return LayoutBuilder(
      builder: (context, constraints) => FittedBox(
        fit: BoxFit.fill,
        alignment: Alignment.topLeft,
        child: SizedBox(
          width: _windowWidth,
          height: constraints.maxHeight * _windowWidth / constraints.maxWidth,
          child: picture,
        ),
      ),
    );
  }
}
