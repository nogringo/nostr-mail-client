import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';

import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/utils/paste_as_plain_text.dart';

/// The default menu of flutter_quill, plus "Paste without formatting".
Widget buildEditorSelectionToolbar(
  BuildContext context,
  QuillRawEditorState editor,
) {
  return TextFieldTapRegion(
    child: AdaptiveTextSelectionToolbar.buttonItems(
      anchors: editor.contextMenuAnchors,
      buttonItems: [
        for (final item in editor.contextMenuButtonItems) ...[
          item,
          if (item.type == ContextMenuButtonType.paste)
            ContextMenuButtonItem(
              label: AppLocalizations.of(context).composePasteAsPlainText,
              onPressed: () {
                editor.hideToolbar();
                editor.controller.pasteAsPlainText();
              },
            ),
        ],
      ],
    ),
  );
}
