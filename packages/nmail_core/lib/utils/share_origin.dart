import 'package:flutter/widgets.dart';

/// The widget of [context] on screen, which the share sheet points from on
/// iPad and macOS.
Rect? shareOriginOf(BuildContext context) {
  final box = context.findRenderObject();
  return box is RenderBox && box.hasSize
      ? box.localToGlobal(Offset.zero) & box.size
      : null;
}
