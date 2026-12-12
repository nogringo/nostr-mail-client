import 'package:nmail_core/l10n/generated/app_localizations.dart';

const _mebibyte = 1024 * 1024;

/// Limits offered for automatic downloads, in bytes. Null downloads any size.
const downloadLimitChoices = <int?>[
  0,
  _mebibyte,
  5 * _mebibyte,
  25 * _mebibyte,
  100 * _mebibyte,
  null,
];

String downloadLimitLabel(int? bytes, AppLocalizations l) {
  if (bytes == null) return l.settingsAutoDownloadAlways;
  if (bytes == 0) return l.settingsAutoDownloadSmallOnly;
  return l.settingsAutoDownloadUpTo(
    l.fileSizeMegabytes('${bytes ~/ _mebibyte}'),
  );
}
