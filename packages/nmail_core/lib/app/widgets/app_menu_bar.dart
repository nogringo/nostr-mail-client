import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/views/compose/widgets/plain_paste_shortcuts.dart';

/// Translates the macOS menu bar of `MainMenu.xib` and carries out its text
/// editing items, which AppKit would apply to Flutter's hidden text view.
///
/// Not a [PlatformMenuBar]: replacing the native menus loses what macOS adds to
/// them, such as Emoji & Symbols, dictation and window tiling.
class AppMenuBar extends StatefulWidget {
  const AppMenuBar({
    super.key,
    required this.onOpenSettings,
    required this.child,
  });

  final VoidCallback onOpenSettings;
  final Widget child;

  @override
  State<AppMenuBar> createState() => _AppMenuBarState();
}

class _AppMenuBarState extends State<AppMenuBar> {
  static const _channel = OptionalMethodChannel(
    'app.nostrmail.client/menu_bar',
  );

  static const _paste = PasteTextIntent(SelectionChangedCause.keyboard);

  static const _intents = <String, Intent>{
    'undo': UndoTextIntent(SelectionChangedCause.keyboard),
    'redo': RedoTextIntent(SelectionChangedCause.keyboard),
    'cut': CopySelectionTextIntent.cut(SelectionChangedCause.keyboard),
    'copy': CopySelectionTextIntent.copy,
    'paste': _paste,
    'pasteAsPlainText': PasteAsPlainTextIntent(),
    'selectAll': SelectAllTextIntent(SelectionChangedCause.keyboard),
  };

  @override
  void initState() {
    super.initState();
    _channel.setMethodCallHandler((call) async {
      if (call.method == 'select') _select(call.arguments as String?);
    });
  }

  @override
  void dispose() {
    _channel.setMethodCallHandler(null);
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final l = AppLocalizations.of(context);
    final material = MaterialLocalizations.of(context);
    _channel.invokeMethod<void>('update', {
      'flutterItems': ['settings', ..._intents.keys],
      'titles': {
        'about': l.menuAbout,
        'settings': l.settingsTitle,
        'hide': l.menuHide,
        'hideOthers': l.menuHideOthers,
        'showAll': l.menuShowAll,
        'quit': l.menuQuit,
        'edit': l.menuEdit,
        'undo': l.actionUndo,
        'redo': l.menuRedo,
        'cut': material.cutButtonLabel,
        'copy': material.copyButtonLabel,
        'paste': material.pasteButtonLabel,
        'pasteAsPlainText': l.composePasteAsPlainText,
        'selectAll': material.selectAllButtonLabel,
        'view': l.menuView,
        'window': l.menuWindow,
        'minimize': l.menuMinimize,
        'zoom': l.menuZoom,
        'bringAllToFront': l.menuBringAllToFront,
        'help': l.menuHelp,
      },
    });
  }

  void _select(String? item) {
    if (item == 'settings') return widget.onOpenSettings();

    final intent = _intents[item];
    final focused = FocusManager.instance.primaryFocus?.context;
    if (intent == null || focused == null) return;

    // Only the rich text editors tell the two pastes apart.
    final isPlainField =
        intent is PasteAsPlainTextIntent &&
        Actions.maybeFind(focused, intent: intent) == null;
    Actions.maybeInvoke(focused, isPlainField ? _paste : intent);
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
