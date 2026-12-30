import 'dart:async';

import 'package:blossom_cache/blossom_cache.dart';
import 'package:blossom_upload_queue_shim_for_ndk/blossom_upload_queue_shim_for_ndk.dart';
import 'package:blossom_upload_queue_shim_for_ndk/sembast_store.dart';
import 'package:broadcast_queue_shim_for_ndk/broadcast_queue_shim_for_ndk.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:get_it/get_it.dart';
import 'package:ndk/ndk.dart';
import 'package:ndk_drift/ndk_drift.dart';
import 'package:ndk_flutter/ndk_flutter.dart';
import 'package:ndk_flutter/l10n/app_localizations.dart' as ndk_flutter;
import 'package:nmail_core/utils/responsive_helper.dart';
import 'package:sync_engine_shim_for_ndk/sync_engine_shim_for_ndk.dart';
import 'package:system_theme/system_theme.dart';
import 'package:toastification/toastification.dart';
import 'package:window_manager/window_manager.dart';
import 'package:flutter_web_plugins/url_strategy.dart';

import 'package:nmail_core/app/config/distribution_config.dart';
import 'package:nmail_core/app/widgets/app_menu_bar.dart';
import 'package:nmail_core/app/widgets/window_caption_bar.dart';
import 'package:nmail_core/app/routes/app_router.dart';
import 'package:nmail_core/app/routes/app_routes.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/controllers/auth_controller.dart';
import 'package:nmail_core/controllers/mailboxes_controller.dart';
import 'package:nmail_core/controllers/settings_controller.dart';
import 'package:nmail_core/services/account_local_data_service.dart';
import 'package:nmail_core/services/address_book_service.dart';
import 'package:nmail_core/services/app_update_service.dart';
import 'package:nmail_core/services/author_blob_service.dart';
import 'package:nmail_core/services/blossom_cache_factory_io.dart'
    if (dart.library.html) 'package:nmail_core/services/blossom_cache_factory_web.dart'
    as blossom_cache_factory;
import 'package:nmail_core/services/contacts_service.dart';
import 'package:nmail_core/services/delivery_alert_service.dart';
import 'package:nmail_core/services/device_connectivity_service.dart';
import 'package:nmail_core/services/mail_database.dart';
import 'package:nmail_core/services/mail_domain_service.dart';
import 'package:nmail_core/services/metadata_service.dart';
import 'package:nmail_core/services/ndk_cache_service.dart';
import 'package:nmail_core/services/nostr_mail_service.dart';
import 'package:nmail_core/services/notification_service.dart';
import 'package:nmail_core/services/push_registration_service.dart';
import 'package:nmail_core/services/push_subscription_service.dart';
import 'package:nmail_core/services/storage_service.dart';
import 'package:nmail_core/services/storage_usage_service.dart';
import 'package:nmail_core/services/theme_service.dart';
import 'package:nmail_core/utils/app_color_schemes.dart';
import 'package:nmail_core/utils/platform_helper.dart';
import 'package:nmail_core/utils/reload_on_newer_schema/reload_on_newer_schema.dart';
import 'package:nmail_core/utils/semantics_focus/semantics_focus.dart';
import 'package:nmail_core/views/startup_error/startup_error_app.dart';

Future<void> runNmailApp({
  required Distribution distribution,
  Future<void> Function()? onReady,
  String? privacyPolicyUrl,
  UnifiedPushDistributorChecker? hasUnifiedPushDistributor,
  String? unifiedPushDistributorInstallUrl,
}) async {
  usePathUrlStrategy();
  WidgetsFlutterBinding.ensureInitialized();
  // web/index.html already blocks the browser menu; without this Flutter shows none either.
  if (kIsWeb) await BrowserContextMenu.disableContextMenu();
  // Flutter web hides the semantics tree until a screen reader clicks its placeholder.
  if (kIsWeb) SemanticsBinding.instance.ensureSemantics();
  keepSemanticsTextFieldFocus();

  try {
    await _initApp(
      distribution: distribution,
      onReady: onReady,
      privacyPolicyUrl: privacyPolicyUrl,
      hasUnifiedPushDistributor: hasUnifiedPushDistributor,
      unifiedPushDistributorInstallUrl: unifiedPushDistributorInstallUrl,
    );
  } catch (error, stack) {
    debugPrint('Nmail could not start: $error\n$stack');
    runApp(StartupErrorApp(error: error, stackTrace: stack));
    return;
  }

  runApp(const MainApp());
}

Future<void> _initApp({
  required Distribution distribution,
  Future<void> Function()? onReady,
  String? privacyPolicyUrl,
  UnifiedPushDistributorChecker? hasUnifiedPushDistributor,
  String? unifiedPushDistributorInstallUrl,
}) async {
  GetIt.I.registerSingleton(
    DistributionConfig(
      distribution: distribution,
      privacyPolicyUrl: privacyPolicyUrl,
      hasUnifiedPushDistributor: hasUnifiedPushDistributor,
      unifiedPushDistributorInstallUrl: unifiedPushDistributorInstallUrl,
    ),
  );

  // Initialize window manager for desktop
  if (PlatformHelper.isDesktop) {
    await windowManager.ensureInitialized();
    const windowOptions = WindowOptions(titleBarStyle: TitleBarStyle.hidden);
    await windowManager.waitUntilReadyToShow(windowOptions, () async {
      await windowManager.show();
      await windowManager.focus();
    });
  }

  // Initialize system theme
  try {
    await SystemTheme.accentColor.load();
  } catch (e) {
    //
  }

  // Initialize storage service
  final storageService = StorageService();
  await storageService.init();
  GetIt.I.registerSingleton(storageService);

  // Initialize NDK with event verification enabled.
  final ndkCacheDatabase = NdkCacheDatabase();
  GetIt.I.registerSingleton(ndkCacheDatabase);
  final cacheManager = await NdkCacheService.createCacheManager(
    storageService,
    ndkCacheDatabase,
  );
  final ndk = Ndk(
    NdkConfig(
      eventVerifier: NdkEventVerifier(),
      eventSignerFactory: NdkEventSignerFactory(),
      cache: cacheManager,
      // Every request names its relays. Omitted, NDK connects to its own
      // default relays.
      bootstrapRelays: [],
      // The broadcast queue passes no `auth`, and DM relays refuse gift wraps
      // from an unauthenticated connection.
      // TODO: ask before authenticating on a relay or Blossom server outside
      // the account's own lists (10002, 10050, 10013, 10063), and remember the
      // answer per server.
      authHandler: (_, _) async => true,
    ),
  );
  GetIt.I.registerSingleton(ndk);
  GetIt.I.registerSingleton(NdkFlutter(ndk: ndk));

  // Reactive in-RAM metadata cache so avatars/names resolve without flashing.
  GetIt.I.registerSingleton(
    MetadataService(),
    dispose: (service) => service.dispose(),
  );
  GetIt.I.registerSingleton(
    AuthorBlobService(),
    dispose: (service) => service.dispose(),
  );
  GetIt.I.registerSingleton(
    MailDomainService(
      dohServer: () => GetIt.I<SettingsController>().dohServer.value,
    ),
  );

  // Initialize Blossom cache and offline queues as app-level singletons.
  // These persist across login/logout — they hold pending work in storageService.db.
  final blossomCache = await blossom_cache_factory.createBlossomCache();
  GetIt.I.registerSingleton<BlossomCache>(blossomCache);

  GetIt.I.registerSingleton(
    OfflineBroadcast.withNdk(ndk, db: storageService.db)..start(),
  );

  GetIt.I.registerSingleton(
    OfflineBlossomUpload.withNdk(
      ndk,
      cache: blossomCache,
      store: SembastUploadQueueStore(storageService.db),
    )..start(),
  );

  // Fills the ndk cache from the relays. NostrMailClient.create() starts it and
  // declares what the active account needs, but never stops nor disposes it.
  GetIt.I.registerSingleton(
    SyncEngine(ndk, store: SembastSyncStore(storageService.db)),
  );

  final mailDatabase = openMailDatabase();
  GetIt.I.registerSingleton(mailDatabase);
  // Before NostrMailService opens the store and runs its migration.
  reloadOnNewerSchema(mailDatabase.schemaVersion);

  GetIt.I.registerSingleton(
    DeviceConnectivityService(),
    dispose: (service) => service.dispose(),
  );

  // Initialize Services and Controllers early for Middlewares
  GetIt.I.registerSingleton(AccountLocalDataService());
  // Reads storage only until a transport exists, so it can be registered
  // before SettingsController loads the per-account notification settings.
  final pushSubscriptions = PushSubscriptionService();
  GetIt.I.registerSingleton(pushSubscriptions);
  unawaited(pushSubscriptions.flushPendingDisables());
  GetIt.I.registerSingleton(await NostrMailService().init());
  final storageUsage = StorageUsageService();
  GetIt.I.registerSingleton(storageUsage);
  // After the mail store's migration, which may have just dropped its tables.
  unawaited(storageUsage.compactIfWasteful());
  GetIt.I.registerSingleton(
    DeliveryAlertService()..start(),
    dispose: (service) => service.dispose(),
  );
  GetIt.I.registerSingleton(
    await AuthController().init(),
    dispose: (controller) => controller.dispose(),
  );

  // Initialize theme service
  GetIt.I.registerSingleton(ThemeService());

  // SettingsController is awaited so the saved theme mode and locale are
  // available before the first frame.
  GetIt.I.registerSingleton(
    await SettingsController().init(),
    dispose: (controller) => controller.dispose(),
  );

  GetIt.I.registerSingleton(await NotificationService().init());
  GetIt.I.registerSingleton(
    PushRegistrationService(
      languageProvider: () =>
          GetIt.I<SettingsController>().notificationLanguageTag,
    ),
    dispose: (service) => service.dispose(),
  );
  GetIt.I.registerSingleton(
    AppUpdateService()..start(),
    dispose: (service) => service.dispose(),
  );
  GetIt.I.registerSingleton(
    AddressBookService()..start(),
    dispose: (service) => service.dispose(),
  );
  GetIt.I.registerLazySingleton(
    ContactsService.new,
    dispose: (service) => service.dispose(),
  );
  GetIt.I.registerSingleton(
    MailboxesController(),
    dispose: (controller) => controller.dispose(),
  );

  // Flavor-specific setup (e.g. FCM on nmail_standard), kept out of core.
  // A push transport that cannot set itself up, because the browser blocks
  // Firebase or no distributor answers, must not keep the app from starting.
  try {
    await onReady?.call();
  } catch (error, stack) {
    debugPrint('Nmail push setup failed: $error\n$stack');
  }
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  /// Where the app draws behind the navigation bar (Android 15+), drops the
  /// system's light scrim, which modal barriers could not dim.
  static SystemUiOverlayStyle _navigationBarStyle(BuildContext context) {
    if (MediaQuery.viewPaddingOf(context).bottom == 0) {
      return const SystemUiOverlayStyle();
    }
    return SystemUiOverlayStyle(
      systemNavigationBarColor: Colors.transparent,
      systemNavigationBarContrastEnforced: false,
      systemNavigationBarIconBrightness:
          Theme.of(context).brightness == Brightness.dark
          ? Brightness.light
          : Brightness.dark,
    );
  }

  @override
  Widget build(BuildContext context) {
    final settingsController = GetIt.I<SettingsController>();

    return ListenableBuilder(
      listenable: Listenable.merge([
        GetIt.I<ThemeService>(),
        settingsController.locale,
        settingsController.themeMode,
      ]),
      builder: (context, _) {
        final lightScheme = appLightColorScheme();
        final darkScheme = appDarkColorScheme();

        final sharedInputDecorationTheme = InputDecorationTheme(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        );

        return ToastificationWrapper(
          child: MaterialApp.router(
            onNavigationNotification:
                AppRouter.shellBackObserver.onNavigationNotification,
            debugShowCheckedModeBanner: false,
            title: 'Nmail',
            locale: settingsController.locale.value,
            theme: ThemeData.from(
              colorScheme: lightScheme,
            ).copyWith(inputDecorationTheme: sharedInputDecorationTheme),
            darkTheme: ThemeData.from(
              colorScheme: darkScheme,
            ).copyWith(inputDecorationTheme: sharedInputDecorationTheme),
            themeMode: settingsController.themeMode.value,
            localizationsDelegates: [
              AppLocalizations.delegate,
              ndk_flutter.AppLocalizations.delegate,
              FlutterQuillLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: AppLocalizations.supportedLocales.toList()
              ..remove(const Locale('en'))
              ..insert(0, const Locale('en')),
            routerConfig: AppRouter.init(),
            builder: (context, child) {
              if (PlatformHelper.isDesktop) {
                final shell = ColoredBox(
                  color: Theme.of(context).colorScheme.surface,
                  child: Stack(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(
                          top: ResponsiveHelper.isMobile(context) ? 32 : 0,
                        ),
                        child: child!,
                      ),
                      const Positioned(
                        top: 0,
                        left: 0,
                        right: 0,
                        child: WindowCaptionBar(),
                      ),
                    ],
                  ),
                );

                if (PlatformHelper.isMacOS) {
                  return AppMenuBar(
                    onOpenSettings: () =>
                        AppRouter.router.go(AppRoutes.settings),
                    child: shell,
                  );
                }
                return DragToResizeArea(child: shell);
              }
              if (PlatformHelper.isAndroid) {
                return AnnotatedRegion<SystemUiOverlayStyle>(
                  value: _navigationBarStyle(context),
                  child: child!,
                );
              }
              return child!;
            },
          ),
        );
      },
    );
  }
}
