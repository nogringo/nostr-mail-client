import 'package:flutter_test/flutter_test.dart';
import 'package:nmail_core/models/app_release.dart';

void main() {
  Map<String, dynamic> asset(String name) => {
    'name': name,
    'browser_download_url': 'https://example.com/$name',
  };

  final release = AppRelease.fromGithubJson({
    'tag_name': 'v0.21.1',
    'html_url': 'https://example.com/v0.21.1',
    'assets': [
      asset('nmail-0.21.1-android-foss-universal.apk'),
      asset('nmail-0.21.1-android-universal.apk'),
      asset('nmail-0.21.1-macos.dmg'),
      asset('nmail-0.21.1-macos.zip'),
    ],
  });

  group('AppRelease.assetUrl', () {
    test('finds a file by the end of its name, whatever the version', () {
      expect(
        release.assetUrl('-macos.dmg'),
        'https://example.com/nmail-0.21.1-macos.dmg',
      );
    });

    test('tells the standard APK from the FOSS one', () {
      expect(
        release.assetUrl('-android-universal.apk'),
        'https://example.com/nmail-0.21.1-android-universal.apk',
      );
    });

    test('is null when no file matches', () {
      expect(release.assetUrl('-windows-setup.exe'), isNull);
    });
  });

  test('a release without assets parses', () {
    final bare = AppRelease.fromGithubJson({
      'tag_name': 'v1.0.0',
      'html_url': 'https://example.com/v1.0.0',
    });
    expect(bare.version, '1.0.0');
    expect(bare.assets, isEmpty);
  });
}
