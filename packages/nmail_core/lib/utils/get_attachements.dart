import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/utils/safe_filename.dart';
import 'package:path/path.dart' as p;

/// Format file size in human-readable format
String formatFileSize(int bytes, AppLocalizations l) {
  final unit = _unitFor(bytes, l);
  return _formatSteps(_stepsIn(bytes, unit).round(), unit, l);
}

/// Formats [parts] and their sum in the unit the sum calls for, rounding the
/// parts so they add up to the total as shown. An empty part reads as a bare
/// zero, a part too small to show as under a tenth of the unit.
({String total, List<String> parts}) formatFileSizes(
  List<int> parts,
  AppLocalizations l,
) {
  final totalBytes = parts.fold(0, (sum, bytes) => sum + bytes);
  final unit = _unitFor(totalBytes, l);
  final total = _stepsIn(totalBytes, unit).round();
  final exact = [for (final bytes in parts) _stepsIn(bytes, unit)];
  final rounded = [for (final steps in exact) steps.floor()];
  final missing = total - rounded.fold<int>(0, (sum, steps) => sum + steps);
  final byRemainder = [for (var i = 0; i < parts.length; i++) i]
    ..sort((a, b) => (exact[b] - rounded[b]).compareTo(exact[a] - rounded[a]));
  for (final i in byRemainder.take(missing)) {
    rounded[i]++;
  }
  String formatPart(int bytes, int steps) => switch ((bytes, steps)) {
    (0, _) => unit.label('0'),
    (_, 0) => l.fileSizeUnder(_formatSteps(1, unit, l)),
    _ => _formatSteps(steps, unit, l),
  };
  return (
    total: _formatSteps(total, unit, l),
    parts: [
      for (var i = 0; i < parts.length; i++) formatPart(parts[i], rounded[i]),
    ],
  );
}

typedef _SizeUnit = ({int bytes, String Function(String size) label});

_SizeUnit _unitFor(int bytes, AppLocalizations l) => switch (bytes) {
  < 1024 => (bytes: 1, label: l.fileSizeBytes),
  < 1024 * 1024 => (bytes: 1024, label: l.fileSizeKilobytes),
  < 1024 * 1024 * 1024 => (bytes: 1024 * 1024, label: l.fileSizeMegabytes),
  _ => (bytes: 1024 * 1024 * 1024, label: l.fileSizeGigabytes),
};

/// Bytes are shown whole, larger units to a tenth.
double _stepsIn(int bytes, _SizeUnit unit) =>
    unit.bytes == 1 ? bytes.toDouble() : bytes * 10 / unit.bytes;

String _formatSteps(int steps, _SizeUnit unit, AppLocalizations l) =>
    unit.bytes == 1
    ? unit.label('$steps')
    : unit.label(NumberFormat('0.0', l.localeName).format(steps / 10));

/// Check if a file is an image based on its extension
bool isImageFile(String filename) {
  final extension = p.extension(filename).toLowerCase();
  return [
    '.jpg',
    '.jpeg',
    '.png',
    '.gif',
    '.bmp',
    '.webp',
    '.ico',
  ].contains(extension);
}

/// Check if a file is a PDF based on its extension
bool isPdfFile(String filename) {
  final extension = p.extension(filename).toLowerCase();
  return extension == '.pdf';
}

/// How the app opens an attachment.
enum AttachmentKind { image, pdf, email, text, other }

/// Laying out a longer text in one piece would stall the UI.
const _maxTextPreviewBytes = 1024 * 1024;

const _textExtensions = {
  '.txt',
  '.text',
  '.log',
  '.csv',
  '.tsv',
  '.md',
  '.json',
  '.xml',
  '.yaml',
  '.yml',
};

bool _isEmail(String filename, String contentType) {
  final type = contentType.toLowerCase();
  return type == 'message/rfc822' ||
      type == 'message/global' ||
      p.extension(filename).toLowerCase() == '.eml';
}

AttachmentKind attachmentKind(
  String filename, {
  required String contentType,
  required int size,
}) {
  if (_isEmail(filename, contentType)) return AttachmentKind.email;
  if (isImageFile(filename)) return AttachmentKind.image;
  if (isPdfFile(filename)) return AttachmentKind.pdf;
  final isText =
      contentType.toLowerCase() == 'text/plain' ||
      _textExtensions.contains(p.extension(filename).toLowerCase());
  if (isText && size <= _maxTextPreviewBytes) return AttachmentKind.text;
  return AttachmentKind.other;
}

/// [filename] fit to show and to save. An attached email always ends in
/// `.eml`: saved without it, nothing would open it again.
String attachmentFilename(
  String? filename, {
  required String contentType,
  required AppLocalizations l,
}) {
  final safe = safeFilename(filename);
  if (!_isEmail(safe ?? '', contentType)) {
    return safe ?? l.emailAttachmentDefaultFilename;
  }
  final name = safe ?? l.emailDefaultFilename;
  if (p.extension(name).toLowerCase() == '.eml') return name;
  return safeFilename('$name.eml')!;
}

/// Get the appropriate icon for an attachment based on its file extension
IconData getAttachmentIcon(String filename) {
  final extension = p.extension(filename).toLowerCase();

  if (extension == '.eml') return Icons.email_outlined;

  // Images
  if ([
    '.jpg',
    '.jpeg',
    '.png',
    '.gif',
    '.bmp',
    '.webp',
    '.svg',
    '.ico',
  ].contains(extension)) {
    return Icons.image;
  }

  // PDF
  if (extension == '.pdf') {
    return Icons.picture_as_pdf;
  }

  // Documents
  if (['.doc', '.docx', '.txt', '.rtf', '.odt', '.pages'].contains(extension)) {
    return Icons.description;
  }

  // Spreadsheets
  if (['.xls', '.xlsx', '.csv', '.ods', '.numbers'].contains(extension)) {
    return Icons.table_chart;
  }

  // Presentations
  if (['.ppt', '.pptx', '.odp', '.key'].contains(extension)) {
    return Icons.slideshow;
  }

  // Archives
  if (['.zip', '.rar', '.7z', '.tar', '.gz', '.bz2'].contains(extension)) {
    return Icons.folder_zip;
  }

  // Audio
  if ([
    '.mp3',
    '.wav',
    '.ogg',
    '.flac',
    '.aac',
    '.m4a',
    '.wma',
  ].contains(extension)) {
    return Icons.audio_file;
  }

  // Video
  if ([
    '.mp4',
    '.avi',
    '.mkv',
    '.mov',
    '.wmv',
    '.flv',
    '.webm',
  ].contains(extension)) {
    return Icons.video_file;
  }

  // Code
  if ([
    '.js',
    '.ts',
    '.py',
    '.java',
    '.c',
    '.cpp',
    '.h',
    '.hpp',
    '.cs',
    '.php',
    '.rb',
    '.go',
    '.rs',
    '.swift',
    '.kt',
    '.dart',
    '.html',
    '.css',
    '.json',
    '.xml',
    '.yaml',
    '.yml',
  ].contains(extension)) {
    return Icons.code;
  }

  // Default attachment icon
  return Icons.attach_file;
}
