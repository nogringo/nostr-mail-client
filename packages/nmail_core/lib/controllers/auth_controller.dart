import 'dart:async';
import 'dart:convert';

import 'package:broadcast_queue_shim_for_ndk/broadcast_queue_shim_for_ndk.dart';
import 'package:get_it/get_it.dart';
import 'package:ndk/data_layer/repositories/signers/nip46_event_signer.dart';
import 'package:ndk/entities.dart';
import 'package:ndk/ndk.dart';
import 'package:ndk/shared/nips/nip01/bip340.dart';
import 'package:ndk_flutter/ndk_flutter.dart';

import 'package:nmail_core/config/nostr_config.dart';
import '../app/routes/app_router.dart';
import '../app/routes/app_routes.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/models/account_signer_kind.dart';
import 'package:nmail_core/models/mailbox.dart';
import 'package:nmail_core/services/metadata_service.dart';
import 'package:nmail_core/services/account_local_data_service.dart';
import 'package:nmail_core/services/nostr_mail_service.dart';
import 'package:nmail_core/services/push_subscription_service.dart';
import 'package:nmail_core/utils/language_tags.dart';
import 'package:nmail_core/utils/primary_email.dart';
import 'package:nmail_core/utils/profile_notifier.dart';
import 'package:nmail_core/utils/toast_helper.dart';
import 'package:flutter/material.dart';
import 'drafts_controller.dart';
import 'inbox_controller.dart';
import 'scheduled_controller.dart';
import 'settings_controller.dart';

class AuthController {
  final _nostrMailService = GetIt.I<NostrMailService>();

  final isLoading = ValueNotifier(false);
  final isLoggedIn = ValueNotifier(false);
  final showMoreOptions = ValueNotifier(false);
  final isRegistering = ValueNotifier(false);
  final showSyncCodeExplanation = ValueNotifier(false);

  /// The active account has no NIP-65 relay list, so the router keeps it on
  /// RelaySetupView until one is found or created.
  final needsRelayListSetup = ValueNotifier(false);
  final usernameController = TextEditingController();
  final shareLanguage = ValueNotifier(true);
  final userMetadata = ProfileNotifier();
  final accountPubkeys = ValueNotifier<List<String>>(const []);
  final activePubkey = ValueNotifier<String?>(null);
  final activeNpub = ValueNotifier<String?>(null);

  /// Account whose switch or removal is running, so the accounts list can show
  /// progress on that row and ignore taps on the others.
  final pendingAccountPubkey = ValueNotifier<String?>(null);

  StreamSubscription<Account?>? _authSubscription;
  int _accountSwitchGeneration = 0;

  Ndk get ndk => GetIt.I<Ndk>();
  NdkFlutter get ndkFlutter => GetIt.I<NdkFlutter>();

  Future<AuthController> init() async {
    isLoading.value = true;
    try {
      await ndkFlutter.restoreAccountsState();
      _refreshAccountsState();

      final pubkey = ndk.accounts.getPublicKey();
      if (pubkey != null) {
        needsRelayListSetup.value = !await _hasRelayList(pubkey);
        if (!needsRelayListSetup.value) {
          await _nostrMailService.activateForCurrentAccount();
        }
        isLoggedIn.value = true;
        // Non-blocking metadata load
        loadUserMetadata();
      }
    } catch (_) {
      // Keep isLoggedIn as false
    } finally {
      isLoading.value = false;
    }
    _authSubscription = ndk.accounts.authStateChanges.listen((_) {
      _refreshAccountsState();
    });
    return this;
  }

  void dispose() {
    _authSubscription?.cancel();
    usernameController.dispose();
    for (final notifier in <ChangeNotifier>[
      isLoading,
      isLoggedIn,
      showMoreOptions,
      isRegistering,
      shareLanguage,
      showSyncCodeExplanation,
      needsRelayListSetup,
      userMetadata,
      accountPubkeys,
      activePubkey,
      activeNpub,
      pendingAccountPubkey,
    ]) {
      notifier.dispose();
    }
  }

  Future<void> loadUserMetadata() async {
    final pk = publicKey;
    if (pk == null) return;

    try {
      final metadata = await GetIt.I<MetadataService>().load(pk);
      if (publicKey != pk) return;
      userMetadata.value = metadata;
    } catch (_) {}
  }

  Future<void> onLoggedIn() async {
    // Adding an account from /accounts/add runs this while another account is
    // still watched, so drop its subscriptions before starting the new ones.
    await _nostrMailService.resetForAccountChange();
    // Before the early return below: RelaySetupView reads `publicKey`, which
    // is this notifier and not ndk, so it would otherwise see the previous
    // account.
    _refreshAccountsState();
    userMetadata.value = null;

    final pubkey = ndk.accounts.getPublicKey();
    if (pubkey != null) {
      if (!await _hasRelayList(pubkey)) {
        // Without a NIP-65 list we don't know which relays to watch, so the
        // subscriptions below must wait until RelaySetupView resolves it.
        // Must be set BEFORE isLoggedIn flips, otherwise the router's
        // refreshListenable bounces the user to /inbox first.
        needsRelayListSetup.value = true;
        isLoggedIn.value = true;
        return;
      }
    }

    await completeLogin();
  }

  Future<bool> _hasRelayList(String pubkey) async {
    final cached = await ndk.config.cache.loadUserRelayList(pubkey);
    return cached != null && cached.relays.isNotEmpty;
  }

  /// Second half of [onLoggedIn], deferred while the relay list is missing.
  Future<void> completeLogin() async {
    await _nostrMailService.activateForCurrentAccount();
    if (GetIt.I.isRegistered<InboxController>()) {
      await GetIt.I<InboxController>().activateForCurrentAccount(
        mailbox: Mailbox.inbox,
      );
    }
    if (GetIt.I.isRegistered<ScheduledController>()) {
      await GetIt.I.unregister<ScheduledController>();
    }
    if (GetIt.I.isRegistered<DraftsController>()) {
      await GetIt.I.unregister<DraftsController>();
    }
    isLoggedIn.value = true;
    // After the activation above: the router leaves RelaySetupView on this flip.
    needsRelayListSetup.value = false;
    loadUserMetadata();
    // authStateChanges fires before the client is attached to the new account,
    // so SettingsController's listener can't read the synced signature yet.
    // Now that the private-settings cache is primed, pull it in.
    unawaited(GetIt.I<SettingsController>().reloadSyncedSettings());
    final pubkey = publicKey;
    if (pubkey != null && GetIt.I.isRegistered<PushSubscriptionService>()) {
      unawaited(GetIt.I<PushSubscriptionService>().refreshAccount(pubkey));
    }
  }

  /// The language the app is shown in, unless it is only the English fallback
  /// for system languages the app does not offer.
  String? appLanguageTag(BuildContext context) {
    final appLocale = Localizations.localeOf(context);
    final isChosen = GetIt.I<SettingsController>().locale.value != null;
    final isSystem = WidgetsBinding.instance.platformDispatcher.locales.any(
      (locale) => locale.languageCode == appLocale.languageCode,
    );
    return isChosen || isSystem ? localeLanguageTag(appLocale) : null;
  }

  Future<void> register() async {
    final isEmpty = usernameController.text.trim().isEmpty;
    final context = AppRouter.rootContext;

    if (isEmpty && context != null) {
      ToastHelper.error(
        context,
        AppLocalizations.of(context).authEnterUsername,
      );
      return;
    }

    if (isEmpty) return;

    isLoading.value = true;

    final language = shareLanguage.value && context != null
        ? appLanguageTag(context)
        : null;

    final keyPair = Bip340.generatePrivateKey();
    ndk.accounts.loginPrivateKey(
      privkey: keyPair.privateKey!,
      pubkey: keyPair.publicKey,
    );
    _refreshAccountsState();

    await ndkFlutter.saveAccountsState();

    final rawName = usernameController.text.trim();
    final formattedName = rawName.toLowerCase().replaceAll(' ', '');

    final metadata = Metadata(
      pubKey: keyPair.publicKey,
      name: formattedName,
      displayName: rawName,
    );
    if (language != null) metadata.setCustomField('languages', [language]);

    final relays = {
      for (var r in NostrConfig.defaultInboxOutboxRelays)
        r: ReadWriteMarker.readWrite,
    };

    final account = ndk.accounts.getLoggedAccount()!;
    final broadcastQueue = GetIt.I<OfflineBroadcast>();

    final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    final userRelayList = UserRelayList(
      pubKey: account.pubkey,
      relays: relays,
      createdAt: now,
      refreshedTimestamp: now,
    );
    // Kinds 0 and 10002 are what every other app bootstraps from, so they go
    // wide: popular + indexers + outbox.
    final signalingTargets = UrlSet.union([
      UrlSet.explicit(
        {...NostrConfig.popularRelays, ...NostrConfig.discoveryRelays}.toList(),
      ),
      UrlSet.outbox(account.pubkey),
    ]);
    // Kinds 10050, 10063 and 10013 are only ever read once the 10002 above has
    // been found, so the outbox relays it names are enough.
    final outboxTargets = UrlSet.outbox(account.pubkey);

    // The queue resolves the outbox sets from the events in the cache, so the
    // signed list must be there before the first broadcast. saveUserRelayList
    // would not do: it stores no event.
    final signedNip65 = await account.signer.sign(
      userRelayList.toNip65().toEvent(),
    );
    await ndk.config.cache.saveEvent(signedNip65);

    // Metadata (kind 0)
    final signedMetadata = await account.signer.sign(metadata.toEvent());
    await ndk.config.cache.saveEvent(signedMetadata);
    await broadcastQueue.broadcast(
      signedMetadata,
      relaySet: signalingTargets,
      pubkey: account.pubkey,
    );

    // NIP-65 relay list (kind 10002)
    await broadcastQueue.broadcast(
      signedNip65,
      relaySet: signalingTargets,
      pubkey: account.pubkey,
    );

    // DM relay list (kind 10050)
    final dmRelays = NostrConfig.defaultDmRelays;
    final unsignedDm = Nip01Event(
      pubKey: account.pubkey,
      kind: dmRelayListKind,
      tags: dmRelays.map((r) => ['relay', r]).toList(),
      content: '',
    );
    final signedDm = await account.signer.sign(unsignedDm);
    await ndk.config.cache.saveEvent(signedDm);
    await broadcastQueue.broadcast(
      signedDm,
      relaySet: outboxTargets,
      pubkey: account.pubkey,
    );

    // Blossom user server list (kind 10063)
    final blossomServers = NostrConfig.defaultBlossomServers;
    final unsignedBlossom = Nip01Event(
      pubKey: account.pubkey,
      kind: blossomServerListKind,
      tags: [
        for (final s in blossomServers) ['server', s],
      ],
      content: '',
    );
    final signedBlossom = await account.signer.sign(unsignedBlossom);
    await ndk.config.cache.saveEvent(signedBlossom);
    await broadcastQueue.broadcast(
      signedBlossom,
      relaySet: outboxTargets,
      pubkey: account.pubkey,
    );

    // Private relay list (kind 10013)
    final privateRelaysPlaintext = jsonEncode([
      for (final r in NostrConfig.recommendedPrivateRelays) ['relay', r],
    ]);
    final unsignedPrivate = Nip01Event(
      pubKey: account.pubkey,
      kind: privateRelayListKind,
      tags: [],
      content: (await account.signer.encryptNip44(
        plaintext: privateRelaysPlaintext,
        recipientPubKey: account.pubkey,
      ))!,
    );
    final signedPrivate = await account.signer.sign(unsignedPrivate);
    await ndk.config.cache.saveEvent(signedPrivate);
    await ndk.decryptedEventPayloads.loadOrDecrypt(
      event: signedPrivate,
      viewerPubKey: account.pubkey,
      scheme: DecryptedPayloadScheme.nip44,
      decrypt: () async => privateRelaysPlaintext,
    );
    await broadcastQueue.broadcast(
      signedPrivate,
      relaySet: outboxTargets,
      pubkey: account.pubkey,
    );

    // Must be set BEFORE onLoggedIn flips isLoggedIn, otherwise the router's
    // refreshListenable bounces the user off /login before this screen renders.
    showSyncCodeExplanation.value = true;

    await onLoggedIn();

    // Clear registration state
    usernameController.clear();
    shareLanguage.value = true;
    isRegistering.value = false;

    isLoading.value = false;
  }

  void continueToInbox() {
    showSyncCodeExplanation.value = false;
    AppRouter.router.go(AppRoutes.inbox);
  }

  Future<void> switchAccount(String pubkey) async {
    if (pubkey == publicKey) return;
    if (!ndk.accounts.hasAccount(pubkey)) return;
    if (pendingAccountPubkey.value != null) return;

    final generation = ++_accountSwitchGeneration;
    pendingAccountPubkey.value = pubkey;

    try {
      await _nostrMailService.resetForAccountChange();
      if (GetIt.I.isRegistered<InboxController>()) {
        await GetIt.I<InboxController>().resetForAccountChange();
        if (generation != _accountSwitchGeneration) return;
      }
      if (GetIt.I.isRegistered<ScheduledController>()) {
        await GetIt.I.unregister<ScheduledController>();
        if (generation != _accountSwitchGeneration) return;
      }
      if (GetIt.I.isRegistered<DraftsController>()) {
        await GetIt.I.unregister<DraftsController>();
        if (generation != _accountSwitchGeneration) return;
      }

      ndk.accounts.switchAccount(pubkey: pubkey);
      _refreshAccountsState();
      userMetadata.value = null;
      unawaited(ndkFlutter.saveAccountsState());
      unawaited(loadUserMetadata());

      final hasRelayList = await _hasRelayList(pubkey);
      if (generation != _accountSwitchGeneration) return;
      needsRelayListSetup.value = !hasRelayList;
      if (!hasRelayList) {
        AppRouter.router.go(AppRoutes.relaySetup);
        return;
      }
      AppRouter.router.go(AppRoutes.inbox);

      await _nostrMailService.activateForCurrentAccount();
      if (generation != _accountSwitchGeneration) return;

      // Not awaited: the cached signature lands before the first await inside,
      // and the relay refresh behind it is best-effort.
      unawaited(GetIt.I<SettingsController>().reloadSyncedSettings());

      // Catches up on a push transport that changed while this account was in
      // the background.
      if (GetIt.I.isRegistered<PushSubscriptionService>()) {
        unawaited(GetIt.I<PushSubscriptionService>().refreshAccount(pubkey));
      }

      if (GetIt.I.isRegistered<InboxController>()) {
        await GetIt.I<InboxController>().activateForCurrentAccount(
          mailbox: Mailbox.inbox,
        );
        if (generation != _accountSwitchGeneration) return;
      }
    } finally {
      // Only release our own lock: a switch that bailed out on a stale
      // generation must not unlock the operation that superseded it.
      if (pendingAccountPubkey.value == pubkey) {
        pendingAccountPubkey.value = null;
      }
    }
  }

  /// Asks the relays to erase the active account (NIP-62 request to vanish),
  /// then removes it from this device. Returns the queued request so the
  /// caller can follow its delivery relay by relay.
  ///
  /// Works offline: the request is signed and queued locally, and the queue
  /// retries it until every relay has answered. It is queued unattributed, so
  /// the account wipe behind it, which drops that account's queue, cannot take
  /// the request down with it.
  ///
  /// Throws when the signer refuses, which leaves the account untouched.
  Future<QueuedBroadcast> deleteAccount({String reason = ''}) async {
    final account = ndk.accounts.getLoggedAccount();
    if (account == null) throw StateError('No account to delete');
    if (pendingAccountPubkey.value != null) {
      throw StateError('Another account operation is running');
    }

    final pubkey = account.pubkey;
    // Cache reads only: deleting an account must not depend on the network.
    final userRelayList = await ndk.config.cache.loadUserRelayList(pubkey);
    final dmRelays = await _nostrMailService.getDmRelays();
    // A relay only honours a request it receives, so aim at every relay this
    // account could have reached: read and write alike, not just the outbox.
    final targets = UrlSet.explicit(
      {
        ...NostrConfig.popularRelays,
        ...NostrConfig.discoveryRelays,
        ...?userRelayList?.relays.keys,
        ...dmRelays,
      }.toList(),
    );

    final unsignedVanish = Nip01Event(
      pubKey: pubkey,
      kind: vanishRequestKind,
      tags: [
        ['relay', vanishAllRelays],
      ],
      content: reason,
    );
    final signedVanish = await account.signer.sign(unsignedVanish);
    final queued = await GetIt.I<OfflineBroadcast>().broadcast(
      signedVanish,
      relaySet: targets,
    );

    await removeAccount(pubkey);
    return queued;
  }

  /// Removes [pubkey] from this device and erases its local data. The active
  /// account goes through [logout] so the fallback switch, push cleanup and
  /// navigation stay in one place.
  Future<void> removeAccount(String pubkey) async {
    if (!ndk.accounts.hasAccount(pubkey)) return;
    if (pendingAccountPubkey.value != null) return;

    pendingAccountPubkey.value = pubkey;
    try {
      if (pubkey == publicKey) {
        await logout();
        return;
      }

      // Snapshot rather than bump: removing an idle account must not abort the
      // tail of a switch that is already in flight.
      final generation = _accountSwitchGeneration;

      if (GetIt.I.isRegistered<PushSubscriptionService>()) {
        await GetIt.I<PushSubscriptionService>().forget(pubkey);
      }

      await GetIt.I<AccountLocalDataService>().clearLocalAccountData(
        pubkey: pubkey,
      );

      // A switch or logout during the wipe may have made this account the
      // active one, and removing it then would clear the logged pubkey and
      // leave the app logged in with no account.
      if (generation != _accountSwitchGeneration) return;
      if (!ndk.accounts.hasAccount(pubkey) || pubkey == publicKey) return;

      // Releases the remote signer connection for bunker accounts.
      await accountFor(pubkey)?.dispose();
      ndk.accounts.removeAccount(pubkey: pubkey);
      await ndkFlutter.saveAccountsState();
      // removeAccount only emits on authStateChanges when it drops the logged
      // account, so refresh the observables ourselves.
      _refreshAccountsState();
    } finally {
      if (pendingAccountPubkey.value == pubkey) {
        pendingAccountPubkey.value = null;
      }
    }
  }

  Future<void> logout({bool clearLocalData = true}) async {
    isLoading.value = true;
    try {
      ++_accountSwitchGeneration;
      final removedPubkey = publicKey;
      if (removedPubkey != null &&
          GetIt.I.isRegistered<PushSubscriptionService>()) {
        await GetIt.I<PushSubscriptionService>().forget(removedPubkey);
      }
      final fallbackPubkey = otherAccountPubkeys.firstOrNull;
      if (GetIt.I.isRegistered<InboxController>()) {
        await GetIt.I<InboxController>().resetForAccountChange();
      }
      if (GetIt.I.isRegistered<ScheduledController>()) {
        await GetIt.I.unregister<ScheduledController>();
      }
      if (GetIt.I.isRegistered<DraftsController>()) {
        await GetIt.I.unregister<DraftsController>();
      }
      if (clearLocalData && removedPubkey != null) {
        await GetIt.I<AccountLocalDataService>().clearLocalAccountData(
          pubkey: removedPubkey,
        );
      }
      await _nostrMailService.logout();
      var fallbackHasRelayList = false;
      if (fallbackPubkey != null) {
        ndk.accounts.switchAccount(pubkey: fallbackPubkey);
        fallbackHasRelayList = await _hasRelayList(fallbackPubkey);
      }
      if (fallbackPubkey != null && fallbackHasRelayList) {
        await _nostrMailService.activateForCurrentAccount();
        unawaited(GetIt.I<SettingsController>().reloadSyncedSettings());
        if (GetIt.I.isRegistered<PushSubscriptionService>()) {
          unawaited(
            GetIt.I<PushSubscriptionService>().refreshAccount(fallbackPubkey),
          );
        }
      }
      await ndkFlutter.saveAccountsState();
      _refreshAccountsState();
      // Only after the refresh: RelaySetupView reads `publicKey`.
      needsRelayListSetup.value =
          fallbackPubkey != null && !fallbackHasRelayList;
      userMetadata.value = null;

      isRegistering.value = false;
      usernameController.clear();
      showMoreOptions.value = false;

      if (fallbackPubkey == null) {
        isLoggedIn.value = false;
        AppRouter.router.go(AppRoutes.login);
        return;
      }

      unawaited(loadUserMetadata());
      if (needsRelayListSetup.value) {
        AppRouter.router.go(AppRoutes.relaySetup);
        return;
      }
      if (GetIt.I.isRegistered<InboxController>()) {
        await GetIt.I<InboxController>().activateForCurrentAccount(
          mailbox: Mailbox.inbox,
        );
      }
      AppRouter.router.go(AppRoutes.inbox);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logoutAll({bool clearLocalData = true}) async {
    isLoading.value = true;
    try {
      ++_accountSwitchGeneration;
      if (GetIt.I.isRegistered<PushSubscriptionService>()) {
        final pushSubscriptions = GetIt.I<PushSubscriptionService>();
        for (final pubkey in accountPubkeys.value) {
          await pushSubscriptions.forget(pubkey);
        }
      }
      if (GetIt.I.isRegistered<InboxController>()) {
        await GetIt.I<InboxController>().resetForAccountChange();
      }
      if (GetIt.I.isRegistered<ScheduledController>()) {
        await GetIt.I.unregister<ScheduledController>();
      }
      if (GetIt.I.isRegistered<DraftsController>()) {
        await GetIt.I.unregister<DraftsController>();
      }
      if (clearLocalData) {
        await GetIt.I<AccountLocalDataService>().clearAllLocalData();
      }

      await _nostrMailService.resetForAccountChange();
      for (final pubkey in accountPubkeys.value) {
        ndk.accounts.removeAccount(pubkey: pubkey);
      }
      await ndkFlutter.saveAccountsState();
      _refreshAccountsState();
      userMetadata.value = null;

      isRegistering.value = false;
      usernameController.clear();
      showMoreOptions.value = false;
      isLoggedIn.value = false;
      AppRouter.router.go(AppRoutes.login);
    } finally {
      isLoading.value = false;
    }
  }

  String? get publicKey => activePubkey.value;

  String? get currentPubkey => activePubkey.value;

  String? get currentNpub => activeNpub.value;

  String? get primaryEmail {
    final npub = activeNpub.value;
    if (npub == null || !_nostrMailService.hasAccount) return null;
    return primaryEmailAddress(
      npub: npub,
      settings: _nostrMailService.client.cachedPrivateSettings(),
    );
  }

  bool get hasMultipleAccounts => accountPubkeys.value.length > 1;

  List<String> get otherAccountPubkeys {
    final current = activePubkey.value;
    return accountPubkeys.value.where((pubkey) => pubkey != current).toList();
  }

  Account? accountFor(String pubkey) => ndk.accounts.accounts[pubkey];

  AccountSignerKind signerKindOf(String pubkey) {
    final account = accountFor(pubkey);
    if (account == null) return AccountSignerKind.external;
    // Class before AccountType: extensions, signer apps and bunkers are all
    // reported as AccountType.externalSigner.
    final signer = account.signer;
    if (signer is Nip07EventSigner) return AccountSignerKind.browserExtension;
    if (signer is Nip55EventSigner) return AccountSignerKind.signerApp;
    if (signer is Nip46EventSigner) return AccountSignerKind.bunker;
    if (account.type == AccountType.privateKey) {
      return AccountSignerKind.privateKey;
    }
    return AccountSignerKind.external;
  }

  void _refreshAccountsState() {
    accountPubkeys.value = ndk.accounts.accounts.keys.toList();
    final pubkey = ndk.accounts.getPublicKey();
    activePubkey.value = pubkey;
    activeNpub.value = pubkey == null ? null : Nip19.encodePubKey(pubkey);
  }

  String? get npub {
    final pk = publicKey;
    if (pk == null) return null;
    return Nip19.encodePubKey(pk);
  }

  String? getNsec() {
    final account = ndk.accounts.getLoggedAccount();
    if (account == null || account.type != AccountType.privateKey) return null;

    final privateKey = (account.signer as dynamic).privateKey as String?;
    if (privateKey == null) return null;

    return Nip19.encodePrivateKey(privateKey);
  }
}
