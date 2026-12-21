import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:ndk/ndk.dart';
import 'package:nostr_mail/nostr_mail.dart' show DownloadLimits;
import 'package:system_theme/system_theme.dart';

import '../app/routes/app_router.dart';
import '../app/routes/app_routes.dart';
import '../controllers/auth_controller.dart';
import 'mail_entry_form_controller.dart';
import 'mailboxes_controller.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/models/background_preset.dart';
import 'package:nmail_core/models/community_theme.dart';
import 'package:nmail_core/models/scheduler_dvm.dart';
import 'package:nmail_core/services/nostr_mail_service.dart';
import 'package:nmail_core/services/notification_service.dart';
import 'package:nmail_core/services/push_registration_service.dart';
import 'package:nmail_core/services/push_subscription_service.dart';
import 'package:nmail_core/services/screen_security.dart';
import 'package:nmail_core/services/storage_service.dart';
import 'package:nmail_core/services/theme_service.dart';
import 'package:nmail_core/utils/seed_color_from_image.dart';

class SettingsController {
  final _storageService = GetIt.I<StorageService>();
  final _themeService = GetIt.I<ThemeService>();
  StreamSubscription? _authSubscription;

  static const _alwaysLoadImagesKey = 'always_load_images';
  static const _dohServerKey = 'doh_server';
  static const defaultDohServer = 'https://cloudflare-dns.com/dns-query';
  static const _backgroundImageKey = 'background_image';
  static const _tiledBackgroundsKey = 'tiled_backgrounds';
  static const themeModeKey = 'theme_mode';
  static const localeKey = 'locale';
  static const _debugToolsUnlockedKey = 'debug_tools_unlocked';
  static const _screenSecurityKey = 'screen_security';
  static const _readingPaneKey = 'reading_pane';
  static const _downloadLimitAllowedKey = 'download_limit_allowed';
  static const _downloadLimitUnknownKey = 'download_limit_unknown';
  static const _noDownloadLimit = -1;
  static const defaultDownloadLimitAllowed = 100 * 1024 * 1024;
  static const defaultDownloadLimitUnknown = 1024 * 1024;

  final alwaysLoadImages = ValueNotifier(false);
  final screenSecurity = ValueNotifier(false);

  /// Shows the open email beside the list of its mailbox, on a window wide
  /// enough for both.
  final readingPane = ValueNotifier(false);
  final dohServer = ValueNotifier(defaultDohServer);

  /// DVMs that each get the emails the active account schedules, never empty.
  final schedulerDvms = ValueNotifier([SchedulerDvm.byDefault]);
  final isSavingSchedulerDvms = ValueNotifier(false);
  Future<void> _schedulerDvmsRefresh = Future.value();

  /// Whether Nostr Mail apps send over Nostr, rather than SMTP, the emails to
  /// the NIP-05 addresses of the active account. Null until read.
  final preferNostr = ValueNotifier<bool?>(null);
  final isSavingPreferNostr = ValueNotifier(false);

  /// Bytes of an email's Blossom body downloaded on its own on this device,
  /// from accepted senders and from senders with no verdict. Null for any
  /// size.
  final downloadLimitAllowed = ValueNotifier<int?>(defaultDownloadLimitAllowed);
  final downloadLimitUnknown = ValueNotifier<int?>(defaultDownloadLimitUnknown);
  final notificationsEnabled = ValueNotifier(false);

  /// Notification setting of every account on this device, keyed by pubkey.
  /// [notificationsEnabled] mirrors the active account's entry.
  final notificationsByAccount = ValueNotifier<Map<String, bool>>(const {});

  /// Null until the user writes one: [signature] then shows the default.
  final emailSignature = ValueNotifier<String?>(null);
  final backgroundImage = ValueNotifier<String?>(null);

  /// Background values of the gallery images repeated as a pattern, on every
  /// account of this device.
  final tiledBackgrounds = ValueNotifier<Set<String>>(const {});
  final themeMode = ValueNotifier(ThemeMode.system);
  final locale = ValueNotifier<Locale?>(null);
  final dynamicTheme = ValueNotifier(true);

  /// `#RRGGBB` seeding the theme while [dynamicTheme] is off, or null for the
  /// system accent color.
  final themeColor = ValueNotifier<String?>(null);

  /// A color from outside the suggested palette, kept while another one is
  /// selected.
  final customThemeColor = ValueNotifier<String?>(null);
  final paletteStyle = ValueNotifier(DynamicSchemeVariant.tonalSpot);

  /// Address of the applied community theme, until a theme setting changes.
  final communityTheme = ValueNotifier<String?>(null);
  final lightSeedColor = ValueNotifier(SystemTheme.accentColor.accent);
  final darkSeedColor = ValueNotifier(SystemTheme.accentColor.accent);
  final debugToolsUnlocked = ValueNotifier(false);

  NostrMailService get _nostrMailService => GetIt.I<NostrMailService>();

  String? get _pubkey => _nostrMailService.getPublicKey();

  String get _backgroundKey =>
      _pubkey != null ? '${_backgroundImageKey}_$_pubkey' : _backgroundImageKey;

  String get notificationLanguageTag {
    final selectedLocale = locale.value;
    if (selectedLocale != null) return selectedLocale.toLanguageTag();

    return _resolveSupportedLocale(
      WidgetsBinding.instance.platformDispatcher.locales,
    ).toLanguageTag();
  }

  /// Awaitable initialisation. Call this once before `runApp` so the first
  /// frame already has the saved theme mode and locale: otherwise MaterialApp
  /// would briefly render with the defaults before `_loadSettings` finishes.
  Future<SettingsController> init() async {
    await _loadSettings();
    _authSubscription = GetIt.I<Ndk>().accounts.authStateChanges.listen(
      (_) => _loadSettings(),
    );
    return this;
  }

  void dispose() {
    _authSubscription?.cancel();
    for (final notifier in <ChangeNotifier>[
      alwaysLoadImages,
      screenSecurity,
      readingPane,
      dohServer,
      schedulerDvms,
      isSavingSchedulerDvms,
      preferNostr,
      isSavingPreferNostr,
      downloadLimitAllowed,
      downloadLimitUnknown,
      notificationsEnabled,
      notificationsByAccount,
      emailSignature,
      backgroundImage,
      tiledBackgrounds,
      themeMode,
      locale,
      dynamicTheme,
      themeColor,
      customThemeColor,
      paletteStyle,
      communityTheme,
      lightSeedColor,
      darkSeedColor,
      debugToolsUnlocked,
    ]) {
      notifier.dispose();
    }
  }

  Future<void> _loadSettings() async {
    final results = await Future.wait([
      _storageService.getSetting<bool>(_alwaysLoadImagesKey),
      _storageService.getSetting<String>(_backgroundKey),
      _storageService.getSetting<int>(themeModeKey),
      _storageService.getSetting<bool>(ThemeService.dynamicThemeKey),
      _storageService.getSetting<String>(ThemeService.themeColorKey),
      _storageService.getSetting<String>(ThemeService.paletteStyleKey),
      _storageService.getSetting<String>(localeKey),
      _storageService.getSetting<String>(_dohServerKey),
      _storageService.getSetting<bool>(_debugToolsUnlockedKey),
      _storageService.getSetting<String>(ThemeService.communityThemeKey),
      _storageService.getSetting<bool>(_screenSecurityKey),
      _storageService.getSetting<List>(_tiledBackgroundsKey),
      _storageService.getSetting<bool>(_readingPaneKey),
    ]);

    alwaysLoadImages.value = (results[0] as bool?) ?? false;
    screenSecurity.value = (results[10] as bool?) ?? false;
    readingPane.value = (results[12] as bool?) ?? false;
    await ScreenSecurity.apply(screenSecurity.value);
    emailSignature.value = _cachedSignature;

    backgroundImage.value = results[1] as String?;
    tiledBackgrounds.value = {...?(results[11] as List?)?.cast<String>()};
    themeMode.value = ThemeMode.values[(results[2] as int?) ?? 0];
    dynamicTheme.value = (results[3] as bool?) ?? true;

    themeColor.value = results[4] as String?;
    if (_isCustomThemeColor(themeColor.value)) {
      customThemeColor.value = themeColor.value;
    }
    paletteStyle.value =
        DynamicSchemeVariant.values.asNameMap()[results[5]] ??
        DynamicSchemeVariant.tonalSpot;
    communityTheme.value = results[9] as String?;

    final savedLocale = results[6] as String?;
    locale.value = _localeFromStorage(savedLocale);
    dohServer.value = (results[7] as String?) ?? defaultDohServer;
    schedulerDvms.value = _dvmsOrDefault(
      await _nostrMailService.getCachedSchedulerDvms(),
    );
    debugToolsUnlocked.value = (results[8] as bool?) ?? false;
    final limits = await storedDownloadLimits(_storageService);
    downloadLimitAllowed.value = limits.allowed;
    downloadLimitUnknown.value = limits.unknown;

    await _loadNotificationSettings();

    await _refreshTheme();

    _refreshSignatureFromRelays();
    _schedulerDvmsRefresh = _refreshSchedulerDvms();
    _refreshPreferNostr();
  }

  /// Covers every account on this device, not only the active one: each carries
  /// its own subscription on the push server.
  Future<void> _loadNotificationSettings() async {
    if (!GetIt.I.isRegistered<PushSubscriptionService>()) return;

    final service = GetIt.I<PushSubscriptionService>();
    final active = _pubkey;
    final loaded = <String, bool>{};

    for (final pubkey in GetIt.I<Ndk>().accounts.accounts.keys) {
      loaded[pubkey] = pubkey == active
          ? await service.resolveEnabled(pubkey)
          : await service.isEnabled(pubkey);
    }

    notificationsByAccount.value = loaded;
    notificationsEnabled.value = active == null
        ? false
        : loaded[active] ?? false;
  }

  String signature(AppLocalizations l) =>
      emailSignature.value ??
      '--\n${l.settingsEmailSignatureDefault}\nhttps://nostrmail.org';

  /// Read the signature from the Nostr private-settings cache (primed by
  /// `NostrMailService.activateForCurrentAccount()`).
  String? get _cachedSignature {
    if (!_nostrMailService.hasAccount) return null;
    return _nostrMailService.client.cachedPrivateSettings()?.signature;
  }

  Future<void> _refreshSignatureFromRelays() async {
    final pubkey = _pubkey;
    if (pubkey == null) return;
    try {
      final remote =
          (await _nostrMailService.client.fetchPrivateSettings())?.signature;
      // An account switch during the fetch would land this on the new account.
      if (_pubkey != pubkey) return;
      if (remote != null) emailSignature.value = remote;
    } catch (_) {
      return;
    }
  }

  Future<void> _refreshSchedulerDvms() async {
    final pubkey = _pubkey;
    if (pubkey == null) return;
    try {
      final dvms = await _nostrMailService.getSchedulerDvms();
      if (_pubkey != pubkey || isSavingSchedulerDvms.value) return;
      schedulerDvms.value = _dvmsOrDefault(dvms);
      await _nostrMailService.locateSchedulerDvms(dvms);
    } catch (_) {
      return;
    }
  }

  /// Turns it on for an account that never published its public settings:
  /// only experienced users want their emails over SMTP.
  Future<void> _refreshPreferNostr() async {
    final pubkey = _pubkey;
    if (pubkey == null) return;
    try {
      final settings = await _nostrMailService.client.fetchPublicSettings(
        pubkey,
      );
      if (_pubkey != pubkey || isSavingPreferNostr.value) return;
      if (settings == null) return await setPreferNostr(true);
      preferNostr.value = settings.preferNostr;
    } catch (_) {
      return;
    }
  }

  /// Shows [value] at once, and the previous one when it could not be
  /// published.
  Future<void> setPreferNostr(bool value) async {
    final pubkey = _pubkey;
    if (pubkey == null || isSavingPreferNostr.value) return;
    final previous = preferNostr.value;
    isSavingPreferNostr.value = true;
    preferNostr.value = value;
    try {
      await _nostrMailService.client.updatePublicSettings(
        preferNostr: value,
        pubkey: pubkey,
      );
    } catch (_) {
      if (_pubkey == pubkey) preferNostr.value = previous;
      rethrow;
    } finally {
      isSavingPreferNostr.value = false;
    }
  }

  /// [schedulerDvms] once the refresh under way is over: right after a login,
  /// they are still the default.
  Future<List<SchedulerDvm>> latestSchedulerDvms() async {
    await _schedulerDvmsRefresh;
    return schedulerDvms.value;
  }

  /// Pull the synced settings into their reactive values. Called by
  /// `AuthController.onLoggedIn` once the client is attached to the new
  /// account, since `authStateChanges` fires before that.
  Future<void> reloadSyncedSettings() async {
    emailSignature.value = _cachedSignature;
    _schedulerDvmsRefresh = _refreshSchedulerDvms();
    preferNostr.value = null;
    _refreshPreferNostr();
    final mailboxes = GetIt.I<MailboxesController>()..applyCached();
    await _refreshSignatureFromRelays();
    mailboxes.applyCached();
  }

  Future<void> setAlwaysLoadImages(bool value) async {
    alwaysLoadImages.value = value;
    await _storageService.saveSetting(_alwaysLoadImagesKey, value);
  }

  Future<void> setReadingPane(bool value) async {
    readingPane.value = value;
    await _storageService.saveSetting(_readingPaneKey, value);
  }

  /// What [setDownloadLimitAllowed] and [setDownloadLimitUnknown] saved on
  /// this device. Read before the mail client exists, which needs them from
  /// its first sync.
  static Future<DownloadLimits> storedDownloadLimits(
    StorageService storage,
  ) async {
    int? decode(int? stored, int? orElse) =>
        stored == null ? orElse : (stored == _noDownloadLimit ? null : stored);
    return _downloadLimits(
      allowed: decode(
        await storage.getSetting<int>(_downloadLimitAllowedKey),
        defaultDownloadLimitAllowed,
      ),
      unknown: decode(
        await storage.getSetting<int>(_downloadLimitUnknownKey),
        defaultDownloadLimitUnknown,
      ),
    );
  }

  /// Blocked senders' bodies are never downloaded on their own.
  static DownloadLimits _downloadLimits({int? allowed, int? unknown}) =>
      DownloadLimits(allowed: allowed, unknown: unknown, blocked: 0);

  Future<void> setDownloadLimitAllowed(int? bytes) =>
      _setDownloadLimit(downloadLimitAllowed, _downloadLimitAllowedKey, bytes);

  Future<void> setDownloadLimitUnknown(int? bytes) =>
      _setDownloadLimit(downloadLimitUnknown, _downloadLimitUnknownKey, bytes);

  Future<void> _setDownloadLimit(
    ValueNotifier<int?> limit,
    String key,
    int? bytes,
  ) async {
    limit.value = bytes;
    await _storageService.saveSetting(key, bytes ?? _noDownloadLimit);
    _applyDownloadLimits();
  }

  /// A higher limit downloads the bodies it now lets through, which the
  /// settings screen has no reason to wait for.
  void _applyDownloadLimits() {
    _nostrMailService.client
        .setDownloadLimits(
          _downloadLimits(
            allowed: downloadLimitAllowed.value,
            unknown: downloadLimitUnknown.value,
          ),
        )
        .ignore();
  }

  Future<void> setScreenSecurity(bool value) async {
    screenSecurity.value = value;
    await ScreenSecurity.apply(value);
    await _storageService.saveSetting(_screenSecurityKey, value);
  }

  /// An empty [value] restores [defaultDohServer].
  Future<void> setDohServer(String value) async {
    final server = value.trim();
    if (server.isEmpty) {
      dohServer.value = defaultDohServer;
      await _storageService.deleteSetting(_dohServerKey);
      return;
    }
    dohServer.value = server;
    await _storageService.saveSetting(_dohServerKey, server);
  }

  static List<SchedulerDvm> _dvmsOrDefault(List<SchedulerDvm> dvms) =>
      dvms.isEmpty ? const [SchedulerDvm.byDefault] : dvms;

  /// Takes the place of the same DVM when it is already there, which is how
  /// its relays are given or changed.
  Future<void> addSchedulerDvm(SchedulerDvm dvm) => _editSchedulerDvms(
    (dvms) => [
      for (final other in dvms) other.pubkey == dvm.pubkey ? dvm : other,
      if (!dvms.any((other) => other.pubkey == dvm.pubkey)) dvm,
    ],
  );

  /// Removing the last one restores the default. Emails already scheduled stay
  /// with the DVMs that hold them.
  Future<void> removeSchedulerDvm(SchedulerDvm dvm) => _editSchedulerDvms(
    (dvms) => [
      for (final other in dvms)
        if (other.pubkey != dvm.pubkey) other,
    ],
  );

  /// Shows what [edit] makes of the list at once, and the list as it was when
  /// it could not be published.
  Future<void> _editSchedulerDvms(
    List<SchedulerDvm> Function(List<SchedulerDvm> dvms) edit,
  ) async {
    if (isSavingSchedulerDvms.value) return;
    final pubkey = _pubkey;
    final previous = schedulerDvms.value;
    isSavingSchedulerDvms.value = true;
    schedulerDvms.value = _dvmsOrDefault(edit(previous));
    try {
      final saved = await _nostrMailService.updateSchedulerDvms((listed) {
        final dvms = edit(_dvmsOrDefault(listed));
        // Left out, the default follows the one of the next versions.
        return dvms.length == 1 && dvms.single.isDefault ? const [] : dvms;
      });
      if (_pubkey == pubkey) schedulerDvms.value = _dvmsOrDefault(saved);
    } catch (_) {
      if (_pubkey == pubkey) schedulerDvms.value = previous;
      rethrow;
    } finally {
      isSavingSchedulerDvms.value = false;
    }
  }

  Future<void> unlockDebugTools() async {
    debugToolsUnlocked.value = true;
    await _storageService.saveSetting(_debugToolsUnlockedKey, true);
  }

  Future<void> lockDebugTools() async {
    debugToolsUnlocked.value = false;
    await _storageService.deleteSetting(_debugToolsUnlockedKey);
  }

  Future<void> setNotificationsEnabled(bool value) async {
    final pubkey = _pubkey;
    if (pubkey == null) {
      notificationsEnabled.value = false;
      return;
    }
    await setNotificationsEnabledFor(pubkey, value);
  }

  /// Enabling requests OS notification permission first; if it is denied the
  /// toggle stays off. The permission is device-wide but the subscription is
  /// per account, so a second account only goes through the transport step.
  Future<void> setNotificationsEnabledFor(String pubkey, bool value) async {
    if (value) {
      if (!GetIt.I<AuthController>().isLoggedIn.value) return;

      final granted = await GetIt.I<NotificationService>().requestPermissions();
      if (!granted) return;

      if (GetIt.I.isRegistered<PushRegistrationService>()) {
        final pushService = GetIt.I<PushRegistrationService>();
        if (!await pushService.requestTransportPermission()) return;
        await pushService.prepareCurrentTransport();
      }
    }

    notificationsByAccount.value = {
      ...notificationsByAccount.value,
      pubkey: value,
    };
    if (pubkey == _pubkey) notificationsEnabled.value = value;

    if (GetIt.I.isRegistered<PushSubscriptionService>()) {
      await GetIt.I<PushSubscriptionService>().setEnabled(
        pubkey: pubkey,
        value: value,
      );
    }
  }

  Future<void> setBackgroundImage(String? value) async {
    await _saveBackgroundImage(value);
    await _forgetCommunityTheme();

    if (dynamicTheme.value) await _refreshTheme();
  }

  Future<void> _saveBackgroundImage(String? value) async {
    backgroundImage.value = value;
    if (value != null && value.isNotEmpty) {
      await _storageService.saveSetting(_backgroundKey, value);
    } else {
      await _storageService.deleteSetting(_backgroundKey);
    }
  }

  Future<void> setBackgroundTiled(String value, bool tiled) async {
    final current = tiledBackgrounds.value;
    if (current.contains(value) == tiled) return;
    tiledBackgrounds.value = tiled
        ? {...current, value}
        : current.difference({value});
    await _storageService.saveSetting(
      _tiledBackgroundsKey,
      tiledBackgrounds.value.toList(),
    );
  }

  Future<void> setThemeMode(ThemeMode value) async {
    await _saveThemeMode(value);
    await _forgetCommunityTheme();
  }

  Future<void> _saveThemeMode(ThemeMode value) async {
    themeMode.value = value;
    await _storageService.saveSetting(themeModeKey, value.index);
  }

  /// Set the app locale, or pass null to follow the system locale.
  Future<void> setLocale(Locale? value) async {
    locale.value = value;
    if (value == null) {
      await _storageService.deleteSetting(localeKey);
    } else {
      await _storageService.saveSetting(localeKey, _localeToStorage(value));
    }

    await _refreshPushRegistrationLanguage();
  }

  Locale? _localeFromStorage(String? value) {
    if (value == null || value.isEmpty) return null;

    final parts = value.replaceAll('-', '_').split('_');
    if (parts.length == 1) return Locale(parts.first);

    return Locale(parts.first, parts[1].toUpperCase());
  }

  String _localeToStorage(Locale value) {
    final countryCode = value.countryCode;
    if (countryCode == null || countryCode.isEmpty) {
      return value.languageCode;
    }

    return '${value.languageCode}_$countryCode';
  }

  Locale _resolveSupportedLocale(List<Locale> preferredLocales) {
    const fallback = Locale('en');
    const supportedLocales = AppLocalizations.supportedLocales;

    for (final preferred in preferredLocales) {
      for (final supported in supportedLocales) {
        if (_localeMatchesExactly(preferred, supported)) return supported;
      }
    }

    for (final preferred in preferredLocales) {
      for (final supported in supportedLocales) {
        if (preferred.languageCode == supported.languageCode) {
          return supported;
        }
      }
    }

    return fallback;
  }

  bool _localeMatchesExactly(Locale a, Locale b) {
    return a.languageCode == b.languageCode &&
        a.scriptCode == b.scriptCode &&
        a.countryCode == b.countryCode;
  }

  Future<void> _refreshPushRegistrationLanguage() async {
    if (!GetIt.I.isRegistered<PushSubscriptionService>()) return;
    await GetIt.I<PushSubscriptionService>().syncAll();
  }

  Future<void> setDynamicTheme(bool value) async {
    await _saveDynamicTheme(value);
    await _forgetCommunityTheme();
    await _refreshTheme();
  }

  Future<void> _saveDynamicTheme(bool value) async {
    dynamicTheme.value = value;
    await _storageService.saveSetting(ThemeService.dynamicThemeKey, value);
  }

  /// [hex] is `#RRGGBB`, or null for the system accent color.
  Future<void> setThemeColor(String? hex) async {
    await _saveThemeColor(hex);
    await _forgetCommunityTheme();
    await _refreshTheme();
  }

  Future<void> _saveThemeColor(String? hex) async {
    themeColor.value = hex;
    if (hex == null) {
      await _storageService.deleteSetting(ThemeService.themeColorKey);
    } else {
      await _storageService.saveSetting(ThemeService.themeColorKey, hex);
    }
  }

  Future<void> pickCustomThemeColor(String hex) async {
    if (_isCustomThemeColor(hex)) customThemeColor.value = hex;
    await setThemeColor(hex);
  }

  /// Where the custom color dialog opens.
  Color get customThemeColorSeed =>
      MailboxesController.parseEntryColor(customThemeColor.value) ??
      MailboxesController.parseEntryColor(themeColor.value) ??
      lightSeedColor.value;

  bool _isCustomThemeColor(String? hex) =>
      hex != null &&
      !MailEntryFormController.palette.containsKey(hex.toUpperCase());

  Future<void> setPaletteStyle(DynamicSchemeVariant value) async {
    paletteStyle.value = value;
    _applyTheme();
    await _storageService.saveSetting(ThemeService.paletteStyleKey, value.name);
    await _forgetCommunityTheme();
  }

  /// [background] is a background value, see [BackgroundPreset].
  Future<void> applyCommunityTheme(
    CommunityTheme theme, {
    required String background,
  }) async {
    final seedHex = MailboxesController.formatEntryColor(theme.seedColor);
    if (_isCustomThemeColor(seedHex)) customThemeColor.value = seedHex;

    paletteStyle.value = theme.variant;
    await _storageService.saveSetting(
      ThemeService.paletteStyleKey,
      theme.variant.name,
    );

    await _saveDynamicTheme(false);
    await _saveThemeColor(seedHex);
    await _saveThemeMode(
      theme.brightness == Brightness.dark ? ThemeMode.dark : ThemeMode.light,
    );
    await _saveBackgroundImage(background);

    await markCommunityTheme(theme.address);

    await _refreshTheme();
  }

  /// Marks [address] as the current look without changing any setting.
  Future<void> markCommunityTheme(String address) async {
    communityTheme.value = address;
    await _storageService.saveSetting(ThemeService.communityThemeKey, address);
  }

  Future<void> _forgetCommunityTheme() async {
    if (communityTheme.value == null) return;
    communityTheme.value = null;
    await _storageService.deleteSetting(ThemeService.communityThemeKey);
  }

  Future<void> _refreshTheme() async {
    final (light, dark) = await _themeSeedColors();
    lightSeedColor.value = light;
    darkSeedColor.value = dark;
    _applyTheme();
  }

  Future<(Color, Color)> _themeSeedColors() async {
    final accent = SystemTheme.accentColor.accent;
    if (!dynamicTheme.value) {
      final seed =
          MailboxesController.parseEntryColor(themeColor.value) ?? accent;
      return (seed, seed);
    }

    final background = backgroundImage.value;
    if (BackgroundPreset.isSystemColorValue(background)) {
      return (accent, accent);
    }

    final preset = background == null || background.isEmpty
        ? BackgroundPreset.defaultPreset()
        : BackgroundPreset.fromStorageValue(background);
    if (preset != null) return (preset.lightSeedColor, preset.darkSeedColor);
    if (!BackgroundPreset.isCustomImageValue(background)) {
      return (accent, accent);
    }

    final seed = await _backgroundImageSeedColor(background!) ?? accent;
    return (seed, seed);
  }

  /// Cached per image, so startup does not decode the background again.
  Future<Color?> _backgroundImageSeedColor(String image) async {
    final key = '${ThemeService.backgroundSeedColorKeyPrefix}$image';
    final cached = MailboxesController.parseEntryColor(
      await _storageService.getSetting<String>(key),
    );
    if (cached != null) return cached;

    try {
      final seed = await seedColorFromImage(
        BackgroundPreset.customImage(image),
      );
      await _storageService.saveSetting(
        key,
        MailboxesController.formatEntryColor(seed),
      );
      return seed;
    } catch (_) {
      return null;
    }
  }

  void _applyTheme() {
    _themeService.setColorSchemes(
      ColorScheme.fromSeed(
        seedColor: lightSeedColor.value,
        dynamicSchemeVariant: paletteStyle.value,
      ),
      ColorScheme.fromSeed(
        seedColor: darkSeedColor.value,
        brightness: Brightness.dark,
        dynamicSchemeVariant: paletteStyle.value,
      ),
    );
  }

  Future<void> resetApplication() async {
    await GetIt.I<AuthController>().logoutAll();

    // Reset in-memory state
    alwaysLoadImages.value = false;
    readingPane.value = false;
    dohServer.value = defaultDohServer;
    schedulerDvms.value = [SchedulerDvm.byDefault];
    preferNostr.value = null;
    downloadLimitAllowed.value = defaultDownloadLimitAllowed;
    downloadLimitUnknown.value = defaultDownloadLimitUnknown;
    _applyDownloadLimits();
    notificationsEnabled.value = false;
    notificationsByAccount.value = const {};
    emailSignature.value = null;
    backgroundImage.value = null;
    themeMode.value = ThemeMode.system;
    locale.value = null;
    dynamicTheme.value = true;
    themeColor.value = null;
    customThemeColor.value = null;
    paletteStyle.value = DynamicSchemeVariant.tonalSpot;
    communityTheme.value = null;
    lightSeedColor.value = SystemTheme.accentColor.accent;
    darkSeedColor.value = SystemTheme.accentColor.accent;
    debugToolsUnlocked.value = false;
    _themeService.clear();

    // Navigate to login
    AppRouter.router.go(AppRoutes.login);
  }
}
