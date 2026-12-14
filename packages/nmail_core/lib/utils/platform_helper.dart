import 'package:flutter/foundation.dart';

abstract class PlatformHelper {
  static bool get isDesktop {
    if (kIsWeb) return false;
    return defaultTargetPlatform == TargetPlatform.linux ||
        defaultTargetPlatform == TargetPlatform.macOS ||
        defaultTargetPlatform == TargetPlatform.windows;
  }

  /// Returns true for desktop and mobile (not web)
  static bool get isNative => !kIsWeb;

  static bool get isAndroid {
    if (kIsWeb) return false;
    return defaultTargetPlatform == TargetPlatform.android;
  }

  static bool get isMacOS {
    if (kIsWeb) return false;
    return defaultTargetPlatform == TargetPlatform.macOS;
  }

  /// share_plus cannot share files on Linux, and on the web it only downloads
  /// them in browsers without the Web Share API.
  static bool get canShareFiles =>
      !kIsWeb && defaultTargetPlatform != TargetPlatform.linux;
}
