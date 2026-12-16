import 'package:flutter/material.dart';

/// A system back closes the drawer of the [Scaffold] above.
///
/// Goes inside the drawer, which is only built while it shows.
class ClosesDrawerOnBack extends StatelessWidget {
  const ClosesDrawerOnBack({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    // Ahead of go_router, which asks the shell's page first even under the
    // shell's drawer. The PopScope tells Android the app takes the back: its
    // predictive back misses the drawer's own handler on a first page.
    return BackButtonListener(
      onBackButtonPressed: () async {
        Scaffold.of(context).closeDrawer();
        return true;
      },
      child: PopScope(canPop: false, child: child),
    );
  }
}
