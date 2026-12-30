import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_quill/flutter_quill.dart';

import 'package:nmail_core/utils/paste_as_plain_text.dart';

class PasteAsPlainTextIntent extends Intent {
  const PasteAsPlainTextIntent();
}

SingleActivator plainPasteShortcut() {
  final isApple =
      defaultTargetPlatform == TargetPlatform.macOS ||
      defaultTargetPlatform == TargetPlatform.iOS;
  return SingleActivator(
    LogicalKeyboardKey.keyV,
    shift: true,
    meta: isApple,
    control: !isApple,
  );
}

/// Empty on the web, where the browser does it without asking for permission
/// to read the clipboard.
Map<ShortcutActivator, Intent> plainPasteShortcuts() => {
  if (!kIsWeb) plainPasteShortcut(): const PasteAsPlainTextIntent(),
  if (!kIsWeb && defaultTargetPlatform == TargetPlatform.macOS)
    // The shortcut of "Paste and Match Style" in the menu bar.
    const SingleActivator(
      LogicalKeyboardKey.keyV,
      shift: true,
      alt: true,
      meta: true,
    ): const PasteAsPlainTextIntent(),
};

Map<Type, Action<Intent>> plainPasteActions(QuillController controller) => {
  PasteAsPlainTextIntent: CallbackAction<PasteAsPlainTextIntent>(
    onInvoke: (_) => controller.pasteAsPlainText(),
  ),
};
