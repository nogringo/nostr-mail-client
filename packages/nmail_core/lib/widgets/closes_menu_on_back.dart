import 'package:flutter/widgets.dart';

/// A system back closes the open menu of the [RawMenuAnchor] above instead of
/// leaving the page: the menu lives in an overlay, which back ignores.
class ClosesMenuOnBack extends StatelessWidget {
  const ClosesMenuOnBack({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !(MenuController.maybeIsOpenOf(context) ?? false),
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) MenuController.maybeOf(context)?.close();
      },
      child: child,
    );
  }
}
