import 'package:nmail_core/l10n/generated/app_localizations.dart';

const _mebibyte = 1024 * 1024;

/// Limits offered for automatic downloads, in bytes. Null downloads any size.
const downloadLimitChoices = <int?>[
  0,
  256 * 1024,
  _mebibyte,
  5 * _mebibyte,
  25 * _mebibyte,
  null,
];

String downloadLimitLabel(int? bytes, AppLocalizations l) {
  if (bytes == null) return l.settingsAutoDownloadAlways;
  if (bytes == 0) return l.settingsAutoDownloadNever;
  final size = bytes % _mebibyte == 0
      ? l.fileSizeMegabytes('${bytes ~/ _mebibyte}')
      : l.fileSizeKilobytes('${bytes ~/ 1024}');
  return l.settingsAutoDownloadUpTo(size);
}
