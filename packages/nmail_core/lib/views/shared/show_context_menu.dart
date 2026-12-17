import 'package:flutter/material.dart';

import 'layout_constants.dart';

/// Shows a desktop right-click menu at [position], kept inside the screen.
/// Completes with what an item pops the menu with.
Future<T?> showContextMenu<T>(
  BuildContext context, {
  required Offset position,
  required List<Widget> Function(BuildContext menuContext) children,
}) {
  final colorScheme = Theme.of(context).colorScheme;

  return showDialog<T>(
    context: context,
    barrierColor: Colors.transparent,
    builder: (menuContext) => Stack(
      children: [
        Positioned.fill(
          child: GestureDetector(onTap: () => Navigator.of(menuContext).pop()),
        ),
        CustomSingleChildLayout(
          delegate: DesktopTextSelectionToolbarLayoutDelegate(anchor: position),
          child: Material(
            color: colorScheme.surfaceContainer,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(LayoutConstants.borderRadius),
              side: BorderSide(color: colorScheme.outlineVariant),
            ),
            clipBehavior: Clip.antiAlias,
            child: IntrinsicWidth(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: children(menuContext),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
