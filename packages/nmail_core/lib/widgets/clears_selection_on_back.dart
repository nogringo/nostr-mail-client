import 'package:flutter/widgets.dart';

import 'closes_menu_on_back.dart';

/// A system back clears the selection instead of leaving the page, once no
/// menu is open.
class ClearsSelectionOnBack extends StatelessWidget {
  const ClearsSelectionOnBack({
    super.key,
    required this.listenable,
    required this.hasSelection,
    required this.clearSelection,
    required this.child,
  });

  final Listenable listenable;
  final ValueGetter<bool> hasSelection;
  final VoidCallback clearSelection;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: listenable,
      builder: (context, child) => PopScope(
        canPop: !hasSelection(),
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop && hasSelection() && !ClosesMenuOnBack.hasOpenMenu) {
            clearSelection();
          }
        },
        child: child!,
      ),
      child: child,
    );
  }
}
