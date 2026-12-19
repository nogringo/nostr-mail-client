import 'package:flutter/material.dart';

import 'closes_menu_on_back.dart';

/// Opens a menu at the pointer on right-click or long-press.
class ContextMenuAnchor extends StatefulWidget {
  const ContextMenuAnchor({
    super.key,
    required this.menuChildren,
    required this.child,
  });

  final List<Widget> menuChildren;
  final Widget child;

  @override
  State<ContextMenuAnchor> createState() => _ContextMenuAnchorState();
}

class _ContextMenuAnchorState extends State<ContextMenuAnchor> {
  Offset _alignmentOffset = Offset.zero;

  void _open(MenuController menu, Offset position) {
    // With no room below the pointer, MenuAnchor flips the menu above the whole
    // child and subtracts this offset: it brings the menu back to the pointer.
    setState(() => _alignmentOffset = Offset(0, -position.dy));
    menu.open(position: position);
  }

  @override
  Widget build(BuildContext context) {
    return MenuAnchor(
      alignmentOffset: _alignmentOffset,
      menuChildren: widget.menuChildren,
      builder: (context, menu, child) => ClosesMenuOnBack(
        child: GestureDetector(
          onSecondaryTapUp: (details) => _open(menu, details.localPosition),
          onLongPressStart: (details) => _open(menu, details.localPosition),
          child: child,
        ),
      ),
      child: widget.child,
    );
  }
}
