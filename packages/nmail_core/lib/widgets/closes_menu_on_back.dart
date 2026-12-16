import 'package:flutter/widgets.dart';

/// A system back closes the open menu of the [RawMenuAnchor] above instead of
/// leaving the page: the menu lives in an overlay, which back ignores.
class ClosesMenuOnBack extends StatefulWidget {
  const ClosesMenuOnBack({super.key, required this.child});

  final Widget child;

  /// Whether the next back goes to a menu, which other back handlers leave to
  /// it.
  static bool get hasOpenMenu => _openMenus > 0;
  static int _openMenus = 0;

  @override
  State<ClosesMenuOnBack> createState() => _ClosesMenuOnBackState();
}

class _ClosesMenuOnBackState extends State<ClosesMenuOnBack> {
  // Follows the menu on rebuild only, so the other handlers of the back that
  // closes it still see it open.
  bool _isOpen = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final isOpen = MenuController.maybeIsOpenOf(context) ?? false;
    if (isOpen == _isOpen) return;
    _isOpen = isOpen;
    ClosesMenuOnBack._openMenus += isOpen ? 1 : -1;
  }

  @override
  void dispose() {
    if (_isOpen) ClosesMenuOnBack._openMenus--;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !_isOpen,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) MenuController.maybeOf(context)?.close();
      },
      child: widget.child,
    );
  }
}
