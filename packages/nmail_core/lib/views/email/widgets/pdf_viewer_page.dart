import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:pdfrx/pdfrx.dart';

import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/views/email/widgets/share_button.dart';
import 'package:nmail_core/views/shared/window_caption_inset.dart';

Future<void> showPdfViewerPage(
  BuildContext context, {
  required String filename,
  required Future<Uint8List?> data,
  VoidCallback? onDownload,
  void Function(Rect? origin)? onShare,
}) {
  return Navigator.of(context, rootNavigator: true).push(
    PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => PdfViewerPage(
        filename: filename,
        data: data,
        onDownload: onDownload,
        onShare: onShare,
      ),
      transitionsBuilder: (context, animation, secondaryAnimation, child) =>
          FadeTransition(opacity: animation, child: child),
    ),
  );
}

class PdfViewerPage extends StatelessWidget {
  const PdfViewerPage({
    super.key,
    required this.filename,
    required this.data,
    this.onDownload,
    this.onShare,
  });

  final String filename;
  final Future<Uint8List?> data;
  final VoidCallback? onDownload;
  final void Function(Rect? origin)? onShare;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);

    return WindowCaptionInset(
      child: Scaffold(
        backgroundColor: Colors.white,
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
        body: FutureBuilder<Uint8List?>(
          future: data,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }
            final bytes = snapshot.data;
            if (bytes == null) {
              return Center(child: Text(l.emailPdfLoadFailed));
            }
            return PdfViewer.data(bytes, sourceName: filename);
          },
        ),
      ),
    );
  }
}
