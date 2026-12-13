import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:nmail_core/app/config/app_config.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/models/app_release.dart';

enum GetAppDevice {
  android('Android'),
  windows('Windows'),
  macos('macOS'),
  linux('Linux');

  const GetAppDevice(this.label);

  static const packageName = 'nmail_core';

  final String label;

  /// Evens out how large the logos look: Windows fills its whole square, Tux
  /// is mostly outline.
  double get logoScale => switch (this) {
    windows => 0.82,
    linux => 1.12,
    _ => 1,
  };

  String get logo => switch (this) {
    android => 'assets/platforms/android.svg',
    windows => 'assets/platforms/windows.svg',
    macos => 'assets/platforms/apple.svg',
    linux => 'assets/platforms/linux.svg',
  };

  /// The device the browser runs on, Android when it is none of them.
  static GetAppDevice get current => switch (defaultTargetPlatform) {
    TargetPlatform.windows => windows,
    TargetPlatform.macOS => macos,
    TargetPlatform.linux => linux,
    _ => android,
  };

  ({GetAppDownload main, GetAppDownload? alternative}) downloads(
    AppRelease? release,
    AppLocalizations l,
  ) {
    // Until the release is known, its page lists every file.
    GetAppDownload file(String label, String suffix) {
      final url = release?.assetUrl(suffix);
      return url == null
          ? GetAppDownload(label, AppConfig.latestReleaseUrl)
          : GetAppDownload(label, url, isFile: true);
    }

    return switch (this) {
      android => (
        main: GetAppDownload(l.getAppInstallZapstore, AppConfig.zapstoreUrl),
        alternative: file(l.getAppDownloadApk, '-android-universal.apk'),
      ),
      windows => (
        main: file(l.getAppDownloadFor(label), '-windows-setup.exe'),
        alternative: null,
      ),
      macos => (
        main: file(l.getAppDownloadFor(label), '-macos.dmg'),
        alternative: null,
      ),
      // Runs on every distribution; the .deb stays on the release page.
      linux => (
        main: file(l.getAppDownloadFor(label), '-linux.AppImage'),
        alternative: null,
      ),
    };
  }
}

class GetAppDownload {
  const GetAppDownload(this.label, this.url, {this.isFile = false});

  final String label;
  final String url;
  final bool isFile;

  void open(BuildContext context) {
    // A file downloads without leaving the app; a page opens in a new tab.
    launchUrl(Uri.parse(url), webOnlyWindowName: isFile ? '_self' : null);
    Navigator.pop(context);
  }
}
