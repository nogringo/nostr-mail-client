import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:flutter_quill/quill_delta.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:nmail_core/app/widgets/app_menu_bar.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/views/compose/widgets/plain_paste_shortcuts.dart';

void main() {
  const channel = MethodChannel('app.nostrmail.client/menu_bar');
  final messenger =
      TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger;
  late List<Map<Object?, Object?>> updates;
  late int settingsOpened;

  setUp(() {
    updates = [];
    settingsOpened = 0;
    messenger.setMockMethodCallHandler(channel, (call) async {
      updates.add(call.arguments as Map<Object?, Object?>);
      return null;
    });
    messenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async => switch (call.method) {
        'Clipboard.getData' => {'text': 'pasted'},
        'Clipboard.hasStrings' => {'value': true},
        _ => null,
      },
    );
    addTearDown(() {
      messenger.setMockMethodCallHandler(channel, null);
      messenger.setMockMethodCallHandler(SystemChannels.platform, null);
    });
  });

  Future<void> pumpBar(
    WidgetTester tester, {
    Locale locale = const Locale('en'),
    Widget child = const SizedBox(),
  }) => tester.pumpWidget(
    MaterialApp(
      locale: locale,
      localizationsDelegates: const [
        ...AppLocalizations.localizationsDelegates,
        FlutterQuillLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (_, child) =>
          AppMenuBar(onOpenSettings: () => settingsOpened++, child: child!),
      home: Scaffold(body: child),
    ),
  );

  Future<void> select(WidgetTester tester, String item) async {
    await messenger.handlePlatformMessage(
      channel.name,
      channel.codec.encodeMethodCall(MethodCall('select', item)),
      (_) {},
    );
    await tester.pumpAndSettle();
  }

  testWidgets('sends the titles again when the language changes', (
    tester,
  ) async {
    await pumpBar(tester);
    await pumpBar(tester, locale: const Locale('fr'));
    await tester.pumpAndSettle();

    expect(
      updates.map((update) => (update['titles'] as Map)['pasteAsPlainText']),
      ['Paste without formatting', 'Coller sans mise en forme'],
    );
  });

  testWidgets('acts on the focused text field', (tester) async {
    final controller = TextEditingController(text: 'hello');
    addTearDown(controller.dispose);
    await pumpBar(
      tester,
      child: TextField(controller: controller, autofocus: true),
    );
    await tester.pumpAndSettle();

    await select(tester, 'selectAll');
    expect(
      controller.selection,
      const TextSelection(baseOffset: 0, extentOffset: 5),
    );
    await select(tester, 'paste');
    expect(controller.text, 'pasted');
    await select(tester, 'pasteAsPlainText');
    expect(controller.text, 'pastedpasted');
  });

  testWidgets('pastes without formatting in a rich text editor', (
    tester,
  ) async {
    final controller = QuillController.basic();
    final focusNode = FocusNode();
    addTearDown(controller.dispose);
    addTearDown(focusNode.dispose);
    await pumpBar(
      tester,
      child: QuillEditor.basic(
        controller: controller,
        focusNode: focusNode,
        config: QuillEditorConfig(customActions: plainPasteActions(controller)),
      ),
    );
    focusNode.requestFocus();
    await tester.pumpAndSettle();

    await select(tester, 'pasteAsPlainText');

    expect(controller.document.toDelta(), Delta()..insert('pasted\n'));
  });

  testWidgets('opens the settings, and ignores the rest without a focus', (
    tester,
  ) async {
    await pumpBar(tester);

    await select(tester, 'paste');
    await select(tester, 'unknown');
    expect(settingsOpened, 0);
    await select(tester, 'settings');
    expect(settingsOpened, 1);
  });

  for (final app in ['nmail_standard', 'nmail_foss']) {
    testWidgets('knows every item of the menu bar of $app', (tester) async {
      await pumpBar(tester);
      final xib = File(
        '../../apps/$app/macos/Runner/Base.lproj/MainMenu.xib',
      ).readAsStringSync();
      final identifiers = RegExp(
        r'<menuItem [^>]*identifier="(\w+)"',
      ).allMatches(xib).map((match) => match[1]);

      final titles = updates.single['titles'] as Map;
      expect(identifiers, unorderedEquals(titles.keys));
      expect(titles.keys, containsAll(updates.single['flutterItems'] as List));
    });
  }
}
