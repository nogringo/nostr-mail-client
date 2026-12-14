import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';

import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/views/email/widgets/share_button.dart';
import 'package:nmail_core/views/shared/window_caption_inset.dart';

Future<void> showTextViewerPage(
  BuildContext context, {
  required String filename,
  required Future<Uint8List?> data,
  VoidCallback? onDownload,
  void Function(Rect? origin)? onShare,
}) {
  return Navigator.of(context, rootNavigator: true).push(
    PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => TextViewerPage(
        filename: filename,
        text: data.then((bytes) => bytes == null ? null : decodeText(bytes)),
        onDownload: onDownload,
        onShare: onShare,
      ),
      transitionsBuilder: (context, animation, secondaryAnimation, child) =>
          FadeTransition(opacity: animation, child: child),
    ),
  );
}

/// UTF-8 when [bytes] are valid UTF-8, Latin-1 otherwise: the part's charset
/// is not kept with the attachment.
String decodeText(Uint8List bytes) {
  String text;
  try {
    text = utf8.decode(bytes);
  } on FormatException {
    text = latin1.decode(bytes);
  }
  // On web, the browser drops each \r from the text Cmd+C copies, which
  // shifts the selection by one character per line.
  return text.replaceFirst('﻿', '').replaceAll('\r\n', '\n');
}

class TextViewerPage extends StatelessWidget {
  const TextViewerPage({
    super.key,
    required this.filename,
    required this.text,
    this.onDownload,
    this.onShare,
  });

  final String filename;
  final Future<String?> text;
  final VoidCallback? onDownload;
  final void Function(Rect? origin)? onShare;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return WindowCaptionInset(
      child: Scaffold(
        appBar: AppBar(
          title: Text(filename, maxLines: 1, overflow: TextOverflow.ellipsis),
          leading: const CloseButton(),
          actionsPadding: .only(right: 8),
          actions: [
            if (onShare case final onShare?) ShareButton(onShare: onShare),
            if (onDownload != null)
              IconButton(
                icon: const Icon(Icons.download),
                onPressed: onDownload,
                tooltip: l.emailDownload,
              ),
          ],
        ),
        body: FutureBuilder<String?>(
          future: text,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }
            final text = snapshot.data;
            if (text == null) {
              return Center(child: Text(l.emailAttachmentLoadFailed));
            }
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: SafeArea(
                top: false,
                child: SelectableText(
                  text,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontFamily: 'monospace',
                    height: 1.4,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
