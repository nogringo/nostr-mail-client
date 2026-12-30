import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:flutter_quill/quill_delta.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/views/compose/widgets/editor_selection_toolbar.dart';
import 'package:nmail_core/views/compose/widgets/plain_paste_shortcuts.dart';

void main() {
  String? clipboard;

  setUp(() {
    clipboard = null;
    final messenger =
        TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
      switch (call.method) {
        case 'Clipboard.getData':
          return {'text': clipboard};
        case 'Clipboard.hasStrings':
          return {'value': clipboard != null};
        case 'Clipboard.setData':
          clipboard = (call.arguments as Map)['text'] as String;
      }
      return null;
    });
    addTearDown(
      () => messenger.setMockMethodCallHandler(SystemChannels.platform, null),
    );
  });

  Future<QuillController> pumpEditor(WidgetTester tester, Delta delta) async {
    final controller = QuillController(
      document: Document.fromDelta(delta),
      selection: const TextSelection.collapsed(offset: 0),
    );
    final focusNode = FocusNode();
    addTearDown(controller.dispose);
    addTearDown(focusNode.dispose);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [
          ...AppLocalizations.localizationsDelegates,
          FlutterQuillLocalizations.delegate,
        ],
        home: Scaffold(
          body: QuillEditor.basic(
            controller: controller,
            focusNode: focusNode,
            config: QuillEditorConfig(
              customShortcuts: plainPasteShortcuts(),
              customActions: plainPasteActions(controller),
              contextMenuBuilder: buildEditorSelectionToolbar,
            ),
          ),
        ),
      ),
    );
    focusNode.requestFocus();
    await tester.pumpAndSettle();
    return controller;
  }

  Future<void> press(WidgetTester tester, List<LogicalKeyboardKey> keys) async {
    for (final key in keys) {
      await tester.sendKeyDownEvent(key);
    }
    for (final key in keys.reversed) {
      await tester.sendKeyUpEvent(key);
    }
    await tester.pumpAndSettle();
  }

  List<LogicalKeyboardKey> shortcutKeys() => [
    defaultTargetPlatform == TargetPlatform.macOS
        ? LogicalKeyboardKey.metaLeft
        : LogicalKeyboardKey.controlLeft,
    LogicalKeyboardKey.shiftLeft,
    LogicalKeyboardKey.keyV,
  ];

  const desktop = TargetPlatformVariant({
    TargetPlatform.macOS,
    TargetPlatform.linux,
    TargetPlatform.windows,
  });

  testWidgets('the shortcut replaces the selection and keeps line breaks', (
    tester,
  ) async {
    final controller = await pumpEditor(
      tester,
      Delta()..insert('Hello world\n'),
    );
    controller.updateSelection(
      const TextSelection(baseOffset: 6, extentOffset: 11),
      ChangeSource.local,
    );
    clipboard = 'void main() {\r\n  run();\r\n}';

    await press(tester, shortcutKeys());

    expect(
      controller.document.toDelta(),
      Delta()..insert('Hello void main() {\n  run();\n}\n'),
    );
    expect(controller.selection, const TextSelection.collapsed(offset: 30));
  }, variant: desktop);

  testWidgets('the shortcut of "Paste and Match Style" works on macOS too', (
    tester,
  ) async {
    final controller = await pumpEditor(tester, Delta()..insert('\n'));
    clipboard = 'text';

    await press(tester, [
      LogicalKeyboardKey.metaLeft,
      LogicalKeyboardKey.altLeft,
      LogicalKeyboardKey.shiftLeft,
      LogicalKeyboardKey.keyV,
    ]);

    expect(controller.document.toPlainText(), 'text\n');
  }, variant: TargetPlatformVariant.only(TargetPlatform.macOS));

  testWidgets('text copied from the editor loses its styles and images', (
    tester,
  ) async {
    final controller = await pumpEditor(
      tester,
      Delta()
        ..insert('plain ')
        ..insert('bold', {'bold': true, 'color': '#ff0000'})
        ..insert('\n'),
    );
    controller.updateSelection(
      const TextSelection(baseOffset: 6, extentOffset: 10),
      ChangeSource.local,
    );
    controller.clipboardSelection(true);
    expect(clipboard, 'bold');
    clipboard = '$clipboard\uFFFC';
    controller.updateSelection(
      const TextSelection.collapsed(offset: 0),
      ChangeSource.local,
    );

    await press(tester, shortcutKeys());

    expect(
      controller.document.toDelta(),
      Delta()
        ..insert('boldplain ')
        ..insert('bold', {'bold': true, 'color': '#ff0000'})
        ..insert('\n'),
    );
  }, variant: desktop);

  testWidgets('the right-click menu offers it after Paste', (tester) async {
    final controller = await pumpEditor(tester, Delta()..insert('Hello\n'));
    clipboard = 'Bye';

    final text = tester.getTopLeft(find.byType(QuillEditor));
    await tester.tapAt(
      text + const Offset(20, 10),
      buttons: kSecondaryMouseButton,
      kind: PointerDeviceKind.mouse,
    );
    await tester.pumpAndSettle();
    final entry = find.text('Paste without formatting');
    expect(
      tester.getTopLeft(entry).dy,
      greaterThan(tester.getTopLeft(find.text('Paste')).dy),
    );
    await tester.tap(entry);
    await tester.pumpAndSettle();

    expect(controller.document.toPlainText(), contains('Bye'));
    expect(entry, findsNothing);
  }, variant: desktop);

  testWidgets('the touch selection menu offers it', (tester) async {
    final controller = await pumpEditor(tester, Delta()..insert('Hello\n'));
    clipboard = 'Bye';

    await tester.longPressAt(
      tester.getTopLeft(find.byType(QuillEditor)) + const Offset(20, 10),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Paste without formatting'));
    await tester.pumpAndSettle();

    expect(controller.document.toPlainText(), 'Bye\n');
    expect(find.text('Paste without formatting'), findsNothing);
  });
}
