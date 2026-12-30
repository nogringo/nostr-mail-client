import 'package:flutter/services.dart';
import 'package:flutter_quill/flutter_quill.dart';

extension PasteAsPlainText on QuillController {
  /// Unlike [clipboardPaste], ignores the HTML of the clipboard and the styles
  /// of text copied from an editor.
  Future<void> pasteAsPlainText() async {
    final clipboard = await Clipboard.getData(Clipboard.kTextPlain);
    final text = clipboard?.text
        ?.replaceAll('\r\n', '\n')
        // Stands for an image in text copied from an editor.
        .replaceAll('\uFFFC', '');
    if (text == null || text.isEmpty) return;
    if (readOnly || !selection.isValid) return;

    replaceText(
      selection.start,
      selection.end - selection.start,
      text,
      TextSelection.collapsed(offset: selection.start + text.length),
    );
  }
}
