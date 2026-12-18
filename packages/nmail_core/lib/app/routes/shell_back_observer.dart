import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// Tells Android whether a back stays in the app, as [WidgetsApp] does, and
/// also while the page on top of the shell holds the back itself.
///
/// go_router reports the shell as taking a back only while it holds more than
/// one page. Any change on the root navigator, such as a dialog closing, then
/// told Android that a back over a lone page with a selection leaves the app.
class ShellBackObserver extends NavigatorObserver {
  Route<dynamic>? _top;
  final _nested = <ShellBackObserver>[];

  /// For a navigator nested in the shell, whose top page counts as well.
  ShellBackObserver nested() {
    final observer = ShellBackObserver();
    _nested.add(observer);
    return observer;
  }

  bool get _topHoldsBack {
    final top = _top;
    return top != null &&
        top.isActive &&
        top.popDisposition == RoutePopDisposition.doNotPop;
  }

  @override
  void didChangeTop(Route<dynamic> topRoute, Route<dynamic>? previousTopRoute) {
    _top = topRoute;
  }

  /// For [WidgetsApp.onNavigationNotification].
  bool onNavigationNotification(NavigationNotification notification) {
    final lifecycle = WidgetsBinding.instance.lifecycleState;
    if (lifecycle == null || lifecycle == AppLifecycleState.detached) {
      return true;
    }
    SystemNavigator.setFrameworkHandlesBack(
      notification.canHandlePop ||
          _topHoldsBack ||
          _nested.any((observer) => observer._topHoldsBack),
    );
    return true;
  }
}
