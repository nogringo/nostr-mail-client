import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/utils/download_limit_label.dart';

void main() {
  test('every offered limit reads as a whole size, never or always', () {
    final l = lookupAppLocalizations(const Locale('en'));
    expect(downloadLimitChoices.map((bytes) => downloadLimitLabel(bytes, l)), [
      'Never',
      'Up to 256 KB',
      'Up to 1 MB',
      'Up to 5 MB',
      'Up to 25 MB',
      'Always',
    ]);
  });

  test('labels follow the locale units', () {
    final l = lookupAppLocalizations(const Locale('fr'));
    expect(downloadLimitLabel(1024 * 1024, l), "Jusqu'à 1 Mo");
  });
}
