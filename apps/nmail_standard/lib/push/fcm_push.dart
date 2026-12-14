import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:get_it/get_it.dart';
import 'package:nmail_core/app/routes/app_router.dart';
import 'package:nmail_core/app/routes/app_routes.dart';
import 'package:nmail_core/services/device_connectivity_service.dart';
import 'package:nmail_core/services/push_registration_service.dart';
import 'package:nmail_core/services/push_subscription_service.dart';

import '../firebase_options.dart';

/// FCM delivery for the standard (Play) flavor. Kept out of nmail_core so the
/// FOSS build never links Firebase. The push server sends notification
/// messages that the OS displays directly; this class only wires up init,
/// the device token, and tap-to-open routing.
class FcmPush {
  static const _webVapidKey =
      'BFMkkTYK_ToRjKT917_8pIHNO4OWeFlia6HGyHTKgGHv9jlv_3ajdSkmUT0HDeE9UcfdMkU2H034pi31e4Tm0zQ';

  static Future<void> init() async {
    if (!_isSupportedPlatform) return;

    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    FirebaseMessaging.onBackgroundMessage(_backgroundHandler);
    FirebaseMessaging.onMessageOpenedApp.listen(_handleTap);

    // Permission and token are network/UI bound; don't block the first frame.
    unawaited(_setup());
  }

  static Future<void> _setup() async {
    final messaging = FirebaseMessaging.instance;
    if (!GetIt.I.isRegistered<PushRegistrationService>()) return;

    final pushService = GetIt.I<PushRegistrationService>();
    pushService.configureTransportLifecycle(
      requestPermission: () => _requestPermission(messaging),
      prepareTransport: () => _refreshToken(messaging),
    );

    // A new token invalidates every account subscribed with the old one.
    messaging.onTokenRefresh.listen((token) {
      _setToken(token);
      unawaited(_syncSubscriptions());
    });

    _retryMissingTokenWhenReachable();
    await _prepareMissingToken();

    final initial = await messaging.getInitialMessage();
    if (initial != null) _handleTap(initial);
  }

  /// Firebase does not retry a token fetch that failed offline, so without
  /// this the device stays unsubscribed until the next launch.
  static void _retryMissingTokenWhenReachable() {
    final device = GetIt.I<DeviceConnectivityService>();
    device.isOffline.addListener(() {
      if (device.isOffline.value) return;
      // The debounced reconnect waits for the network to carry traffic.
      unawaited(device.reconnectSoon().then((_) => _prepareMissingToken()));
    });
    AppLifecycleListener(
      onResume: () {
        if (!device.isOffline.value) unawaited(_prepareMissingToken());
      },
    );
  }

  static Future<void>? _preparing;

  static Future<void> _prepareMissingToken() {
    return _preparing ??= _prepareTokenIfMissing().whenComplete(
      () => _preparing = null,
    );
  }

  static Future<void> _prepareTokenIfMissing() async {
    final pushService = GetIt.I<PushRegistrationService>();
    if (pushService.currentTransport != null) return;
    if (!await _hasEnabledAccount()) return;

    await pushService.prepareCurrentTransport();
    await _syncSubscriptions();
  }

  static Future<bool> _requestPermission(FirebaseMessaging messaging) async {
    final settings = await messaging.requestPermission();
    return settings.authorizationStatus == AuthorizationStatus.authorized ||
        settings.authorizationStatus == AuthorizationStatus.provisional;
  }

  static Future<void> _refreshToken(FirebaseMessaging messaging) async {
    if (kIsWeb && _webVapidKey.isEmpty) {
      return;
    }

    _setToken(
      await messaging.getToken(
        vapidKey: kIsWeb ? _webVapidKey : null,
        serviceWorkerScriptPath: kIsWeb ? _webServiceWorkerPath : null,
      ),
    );
  }

  // firebase-messaging-sw.js reads its Firebase config from this query string.
  static String get _webServiceWorkerPath {
    final options = DefaultFirebaseOptions.currentPlatform;
    return Uri(
      path: 'firebase-messaging-sw.js',
      queryParameters: {
        'apiKey': options.apiKey,
        'appId': options.appId,
        'messagingSenderId': options.messagingSenderId,
        'projectId': options.projectId,
      },
    ).toString();
  }

  static void _handleTap(RemoteMessage message) {
    final nevent = message.data['nevent'];
    AppRouter.router.go(
      nevent is String && nevent.isNotEmpty
          ? '${AppRoutes.inbox}/email/$nevent'
          : AppRoutes.inbox,
    );
  }

  static void _setToken(String? token) {
    if (token == null || token.isEmpty) return;
    if (!GetIt.I.isRegistered<PushRegistrationService>()) return;

    GetIt.I<PushRegistrationService>().setCurrentTransport(
      PushTransport.fcm(token: token),
    );
  }

  static Future<void> _syncSubscriptions() async {
    if (!GetIt.I.isRegistered<PushSubscriptionService>()) return;
    await GetIt.I<PushSubscriptionService>().syncAll();
  }

  static Future<bool> _hasEnabledAccount() async {
    if (!GetIt.I.isRegistered<PushSubscriptionService>()) return false;
    return GetIt.I<PushSubscriptionService>().hasEnabledAccount();
  }

  static bool get _isSupportedPlatform {
    if (kIsWeb) return true;
    return defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS ||
        defaultTargetPlatform == TargetPlatform.macOS;
  }
}

/// Runs in a background isolate. Notification messages are shown by the OS, so
/// there is nothing to do here yet; kept for future data-message handling.
@pragma('vm:entry-point')
Future<void> _backgroundHandler(RemoteMessage message) async {}
