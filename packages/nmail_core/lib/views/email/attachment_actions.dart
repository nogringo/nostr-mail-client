import 'dart:typed_data';

import 'package:archive/archive.dart' show Archive, ArchiveFile, ZipEncoder;
import 'package:file_picker/file_picker.dart' show FilePicker;
import 'package:flutter/widgets.dart' show Rect;
import 'package:mime/mime.dart' show lookupMimeType;
import 'package:share_plus/share_plus.dart' show ShareParams, SharePlus, XFile;

import 'package:nmail_core/app/routes/app_router.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/services/android_file_saver.dart';
import 'package:nmail_core/utils/get_attachements.dart';
import 'package:nmail_core/utils/platform_helper.dart';
import 'package:nmail_core/utils/safe_filename.dart';
import 'package:nmail_core/utils/toast_helper.dart';
import 'package:nmail_core/utils/unique_filename.dart';
import 'package:nmail_core/utils/write_file_to_directory_io.dart'
    if (dart.library.html) 'package:nmail_core/utils/write_file_to_directory_web.dart';
import 'package:nmail_core/views/email/attached_email_view.dart';
import 'package:nmail_core/views/email/widgets/image_viewer_page.dart';
import 'package:nmail_core/views/email/widgets/pdf_viewer_page.dart';
import 'package:nmail_core/views/email/widgets/text_viewer_page.dart';

typedef AttachmentBytes = Future<Uint8List?> Function();

/// Shows what the app can display and saves the rest.
void openAttachment({
  required String filename,
  required AttachmentKind kind,
  required AttachmentBytes load,
}) {
  final context = AppRouter.rootContext!;
  void save() => saveAttachment(filename, load);
  final share = PlatformHelper.canShareFiles
      ? (Rect? origin) => shareAttachment(filename, load, origin: origin)
      : null;
  switch (kind) {
    case AttachmentKind.image:
      showImageViewerPage(
        context,
        filename: filename,
        imageData: load(),
        onDownload: save,
        onShare: share,
      );
    case AttachmentKind.pdf:
      showPdfViewerPage(
        context,
        filename: filename,
        data: load(),
        onDownload: save,
        onShare: share,
      );
    case AttachmentKind.text:
      showTextViewerPage(
        context,
        filename: filename,
        data: load(),
        onDownload: save,
        onShare: share,
      );
    case AttachmentKind.email:
      showAttachedEmailPage(
        context,
        filename: filename,
        data: load(),
        onDownload: save,
        onShare: share,
      );
    case AttachmentKind.other:
      save();
  }
}

Future<void> shareAttachment(
  String filename,
  AttachmentBytes load, {
  Rect? origin,
}) async {
  final l = AppLocalizations.of(AppRouter.rootContext!);
  final bytes = await load();
  if (bytes == null) {
    ToastHelper.error(AppRouter.rootContext!, l.emailAttachmentLoadFailed);
    return;
  }

  try {
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile.fromData(bytes, mimeType: _mimeTypeOf(filename))],
        fileNameOverrides: [filename],
        sharePositionOrigin: origin,
      ),
    );
  } catch (e) {
    ToastHelper.error(
      AppRouter.rootContext!,
      l.emailFileShareFailed(e.toString()),
    );
  }
}

Future<void> saveAttachment(String filename, AttachmentBytes load) async {
  final l = AppLocalizations.of(AppRouter.rootContext!);
  final bytes = await load();
  if (bytes == null) {
    ToastHelper.error(AppRouter.rootContext!, l.emailAttachmentLoadFailed);
    return;
  }

  try {
    if (PlatformHelper.isAndroid) {
      await AndroidFileSaver.saveToDownloads(
        fileName: filename,
        bytes: bytes,
        mimeType: _mimeTypeOf(filename),
      );
      ToastHelper.success(AppRouter.rootContext!, l.emailFileSaved);
    } else {
      await FilePicker.saveFile(
        fileName: filename,
        bytes: bytes,
        mimeType: _mimeTypeOf(filename),
      );
    }
  } catch (e) {
    ToastHelper.error(
      AppRouter.rootContext!,
      l.emailFileSaveFailed(e.toString()),
    );
  }
}

/// Android saves each file to Downloads, desktop to a folder the user picks,
/// web to one zip named [zipName].
Future<void> saveAllAttachments(
  List<({String filename, AttachmentBytes load})> attachments, {
  required String zipName,
}) async {
  final l = AppLocalizations.of(AppRouter.rootContext!);

  String? directory;
  if (PlatformHelper.isDesktop) {
    directory = await FilePicker.getDirectoryPath();
    if (directory == null) return;
  }

  final zip = Archive();
  int successCount = 0;
  int failureCount = 0;

  for (final (:filename, :load) in attachments) {
    final fileData = await load();
    if (fileData == null) {
      failureCount++;
      continue;
    }

    try {
      if (PlatformHelper.isAndroid) {
        await AndroidFileSaver.saveToDownloads(
          fileName: filename,
          bytes: fileData,
          mimeType: _mimeTypeOf(filename),
        );
      } else if (directory != null) {
        await writeFileToDirectory(directory, filename, fileData);
      } else {
        final name = uniqueFilename(filename, (n) => zip.find(n) != null);
        zip.addFile(ArchiveFile.bytes(name, fileData));
      }
      successCount++;
    } catch (e) {
      failureCount++;
    }
  }

  if (zip.isNotEmpty) {
    try {
      await FilePicker.saveFile(
        fileName: safeFilename('$zipName.zip')!,
        bytes: ZipEncoder().encodeBytes(zip),
        mimeType: 'application/zip',
      );
    } catch (e) {
      ToastHelper.error(
        AppRouter.rootContext!,
        l.emailFileSaveFailed(e.toString()),
      );
      return;
    }
  }

  if (failureCount == 0) {
    if (PlatformHelper.isAndroid) {
      ToastHelper.success(
        AppRouter.rootContext!,
        l.emailDownloadedAllSuccess(successCount),
      );
    }
  } else if (successCount == 0) {
    ToastHelper.error(
      AppRouter.rootContext!,
      l.emailDownloadedAllFailed(failureCount),
    );
  } else {
    ToastHelper.info(
      AppRouter.rootContext!,
      l.emailDownloadedMixed(successCount, failureCount),
    );
  }
}

// From the filename, not the sender's Content-Type, so Android MediaStore
// never appends an extension to match a mislabeled part.
String _mimeTypeOf(String filename) =>
    lookupMimeType(filename) ?? 'application/octet-stream';
