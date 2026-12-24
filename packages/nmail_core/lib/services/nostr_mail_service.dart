import 'dart:convert';
import 'dart:math';

import 'package:blossom_cache/blossom_cache.dart';
import 'package:blossom_upload_queue_shim_for_ndk/blossom_upload_queue_shim_for_ndk.dart';
import 'package:broadcast_queue_shim_for_ndk/broadcast_queue_shim_for_ndk.dart';
import 'package:get_it/get_it.dart';
import 'package:ndk/entities.dart';
import 'package:ndk/ndk.dart';
import 'package:ndk/domain_layer/entities/filter.dart' as ndk_filter;
import 'package:nostr_mail/nostr_mail.dart';
import 'package:sync_engine_shim_for_ndk/sync_engine_shim_for_ndk.dart';

import 'package:nmail_core/config/nostr_config.dart';
import 'package:nmail_core/controllers/settings_controller.dart';
import 'package:nmail_core/models/scheduler_dvm.dart';
import 'package:nmail_core/services/storage_service.dart';

const dmRelayListKind = 10050;
const blossomServerListKind = 10063;

/// Blossom servers where others send the account blobs (BUD: Inbox servers).
const blossomInboxServerListKind = 11708;

/// NIP-37 relays for private content, listed encrypted in the content.
const privateRelayListKind = 10013;

/// Generic Lists, each named by its `d` tag.
const genericListKind = 36205;

/// Generic list of the DVMs sending what the account schedules, shared by all
/// its clients and encrypted in the content.
const schedulerDvmsListName = 'scheduler-dvms';

/// NIP-62 request to vanish.
const vanishRequestKind = 62;

/// Sentinel [vanishRequestKind] relay tag asking every relay that receives the
/// request to honour it, not just the ones named in it.
const vanishAllRelays = 'ALL_RELAYS';

/// Information about email sync status from relays
class EmailSyncStatus {
  final String relayUrl;
  final DateTime oldest;
  final DateTime newest;

  const EmailSyncStatus({
    required this.relayUrl,
    required this.oldest,
    required this.newest,
  });
}

/// Owns the one [NostrMailClient] of the process. The client is account
/// agnostic: its managers read the logged account from ndk on every call and
/// its settings cache is keyed by pubkey, so an account change only detaches
/// and re-attaches it. Never dispose it: that closes the scheduler for good.
class NostrMailService {
  late final NostrMailClient client;

  final _storageService = GetIt.I<StorageService>();
  final _ndk = GetIt.I<Ndk>();

  bool get hasAccount => _ndk.accounts.getPublicKey() != null;

  /// Stream of relay connectivity changes. One entry per connection, and a
  /// relay reached under several identities has one connection each.
  Stream<List<RelayConnectivity>> get relayConnectivityChanges =>
      _ndk.connectivity.relayConnectivityChanges;

  Future<NostrMailService> init() async {
    client = await NostrMailClient.create(
      ndk: _ndk,
      database: GetIt.I<NostrMailDatabase>(),
      db: _storageService.db,
      blossomCache: GetIt.I<BlossomCache>(),
      syncEngine: GetIt.I<SyncEngine>(),
      broadcastQueue: GetIt.I<OfflineBroadcast>(),
      blossomUploadQueue: GetIt.I<OfflineBlossomUpload>(),
      defaultNip65Relays: NostrConfig.recommendedInboxOutboxRelays,
      downloadLimits: await SettingsController.storedDownloadLimits(
        _storageService,
      ),
    );
    return this;
  }

  /// Drops the relay subscriptions and the DVM listener of the account that is
  /// going away. Both restart on the next [activateForCurrentAccount].
  Future<void> resetForAccountChange() async {
    client.stopWatching();
    await client.stopScheduling();
  }

  /// Primes the private-settings cache so `cachedPrivateSettings` is readable
  /// synchronously right after an account becomes active, and starts
  /// [republishMissingLists].
  Future<void> activateForCurrentAccount() async {
    if (!hasAccount) return;
    republishMissingLists().ignore();
    await client.getLocalPrivateSettings();
  }

  /// Sends the lists that only this device holds to the outbox relays of the
  /// account, as they were signed.
  ///
  /// Up to 0.22.0, registration queued them for no relay at all, and the queue
  /// never retries that.
  Future<void> republishMissingLists() async {
    final pubkey = getPublicKey();
    if (pubkey == null) return;
    final outbox = await _outboxRelaysOf(pubkey);
    if (outbox.isEmpty) return;

    const kinds = [
      dmRelayListKind,
      blossomServerListKind,
      privateRelayListKind,
    ];
    final response = _ndk.requests.query(
      name: 'own-lists',
      filter: ndk_filter.Filter(kinds: kinds, authors: [pubkey]),
      explicitRelays: outbox,
      timeout: const Duration(seconds: 10),
      cacheRead: false,
    );
    final published = await response.future;
    final outcomes = await response.relayOutcomesDone;
    if (!outcomes.values.any((o) => o.status == RelayRequestStatus.eose)) {
      return;
    }

    for (final kind in kinds) {
      final list = await _cachedList(pubkey, kind);
      if (list == null) continue;
      final isPublished = published.any(
        (event) => event.kind == kind && event.createdAt >= list.createdAt,
      );
      // The account may have been removed from the device meanwhile.
      if (isPublished || !_ndk.accounts.hasAccount(pubkey)) continue;
      await GetIt.I<OfflineBroadcast>().broadcast(
        list,
        relaySet: UrlSet.explicit(outbox),
        pubkey: pubkey,
      );
    }
  }

  String? getPublicKey() {
    return _ndk.accounts.getPublicKey();
  }

  Future<void> logout() async {
    await resetForAccountChange();
    _ndk.accounts.logout();
  }

  Future<void> clearLocalAccountData({required String pubkey}) {
    return client.clearLocalAccountData(pubkey: pubkey);
  }

  Future<void> clearAllLocalData() {
    return client.clearAllLocalData();
  }

  /// Returns the current user's NIP-65 outbox (write/readWrite) relays from
  /// the cache, empty when there are none.
  ///
  /// Login waits for a NIP-65 list in the cache, so there is no network lookup.
  Future<List<String>> getOutboxRelays() async {
    final pubkey = _ndk.accounts.getPublicKey();
    if (pubkey == null) return [];
    return _outboxRelaysOf(pubkey);
  }

  Future<List<String>> _outboxRelaysOf(String pubkey) async {
    final userRelayList = await _ndk.config.cache.loadUserRelayList(pubkey);
    return userRelayList?.writeUrls.toList() ?? [];
  }

  /// Get the user's DM relay list (kind 10050) from local cache
  Future<List<String>> getDmRelays() async {
    final pubkey = _ndk.accounts.getPublicKey();
    if (pubkey == null) return [];

    final events = await _ndk.config.cache.loadEvents(
      pubKeys: [pubkey],
      kinds: [dmRelayListKind],
    );

    if (events.isEmpty) return [];

    // Get the most recent event
    final latestEvent = events.reduce(
      (a, b) => a.createdAt > b.createdAt ? a : b,
    );

    final List<String> relays = [];
    for (final tag in latestEvent.tags) {
      if (tag.isNotEmpty && tag[0] == 'relay' && tag.length > 1) {
        relays.add(tag[1]);
      }
    }

    return relays;
  }

  /// Get the user's private relay list (kind 10013), see [_fetchList].
  Future<List<String>> getPrivateRelays() async {
    final account = _ndk.accounts.getLoggedAccount();
    if (account == null) return [];

    final event = await _fetchList(account, privateRelayListKind);
    if (event == null) return [];
    return [
      for (final tag in await _allTags(event, account))
        if (tag.length > 1 && tag[0] == 'relay') tag[1],
    ];
  }

  /// The scheduled emails, once the feedback of their DVMs has been looked for:
  /// before that, a DVM that answered can look silent.
  Stream<List<ScheduledEmail>> watchSyncedScheduledEmails() async* {
    if (!hasAccount) return;
    try {
      await client.startScheduling();
    } catch (_) {
      return;
    }
    yield* client.watchScheduledEmails();
  }

  /// The DVMs of the user's [schedulerDvmsListName] list, empty when there is
  /// none, see [_fetchList].
  Future<List<SchedulerDvm>> getSchedulerDvms() async {
    final account = _ndk.accounts.getLoggedAccount();
    if (account == null) return [];
    return _fetchSchedulerDvms(account);
  }

  /// [getSchedulerDvms] without the relays nor the signer: empty as well when
  /// this device has not decrypted the list yet.
  Future<List<SchedulerDvm>> getCachedSchedulerDvms() async {
    final pubkey = _ndk.accounts.getPublicKey();
    if (pubkey == null) return [];

    final event = await _cachedList(
      pubkey,
      genericListKind,
      name: schedulerDvmsListName,
    );
    if (event == null) return [];
    final plaintext = await _ndk.decryptedEventPayloads.loadCachedPlaintext(
      eventId: event.id,
      viewerPubKey: pubkey,
    );
    try {
      return SchedulerDvm.listFromTags([
        ...event.tags,
        if (plaintext != null) ..._decodeTags(plaintext),
      ]);
    } on FormatException {
      return [];
    }
  }

  /// Publishes what [edit] makes of the latest [getSchedulerDvms], and returns
  /// it. Throws when that one cannot be known.
  Future<List<SchedulerDvm>> updateSchedulerDvms(
    List<SchedulerDvm> Function(List<SchedulerDvm> dvms) edit,
  ) async {
    final account = _ndk.accounts.getLoggedAccount();
    if (account == null) throw StateError('No account');

    final dvms = await locateSchedulerDvms(
      edit(await _fetchSchedulerDvms(account)),
    );
    await publishPrivateTags(
      account,
      kind: genericListKind,
      name: schedulerDvmsListName,
      tags: [for (final dvm in dvms) dvm.toTag()],
    );
    return dvms;
  }

  /// Reads the relay list of each DVM into the ndk cache, where the scheduler
  /// finds it even when no indexer has it, and returns the DVMs with the relay
  /// that served it. A DVM whose list is not found is returned as is.
  Future<List<SchedulerDvm>> locateSchedulerDvms(List<SchedulerDvm> dvms) =>
      Future.wait(dvms.map(_locateSchedulerDvm));

  Future<SchedulerDvm> _locateSchedulerDvm(SchedulerDvm dvm) async {
    final relays = dvm.relays.isNotEmpty
        ? dvm.relays
        : {...NostrConfig.popularRelays, ...NostrConfig.discoveryRelays};
    final events = await _ndk.requests
        .query(
          name: 'scheduler-dvm-relays',
          filter: ndk_filter.Filter(
            kinds: [Nip65.kKind],
            authors: [dvm.pubkey],
            limit: 1,
          ),
          explicitRelays: relays,
          timeout: const Duration(seconds: 5),
          cacheRead: false,
        )
        .future;
    if (events.isEmpty) return dvm;

    final sources = await _ndk.config.cache.loadEventSources(
      _latest(events)!.id,
    );
    final serving = relays.where(sources.contains).firstOrNull;
    if (serving == null) return dvm;
    return SchedulerDvm(pubkey: dvm.pubkey, relays: [serving]);
  }

  Future<List<SchedulerDvm>> _fetchSchedulerDvms(Account account) async {
    final event = await _fetchList(
      account,
      genericListKind,
      name: schedulerDvmsListName,
    );
    if (event == null) return [];
    return SchedulerDvm.listFromTags(await _allTags(event, account));
  }

  /// The [kind] list of [account] from its outbox relays, falling back to the
  /// cache when there are none or none answers. Null when there is no list.
  ///
  /// Throws when the list cannot be known, so an edit never overwrites entries
  /// that were not read.
  Future<Nip01Event?> _fetchList(
    Account account,
    int kind, {
    String? name,
  }) async {
    final outbox = await _outboxRelaysOf(account.pubkey);
    var anyRelayAnswered = false;
    if (outbox.isNotEmpty) {
      final response = _ndk.requests.query(
        name: name ?? 'list-$kind',
        filter: ndk_filter.Filter(
          kinds: [kind],
          authors: [account.pubkey],
          dTags: name == null ? null : [name],
          limit: 1,
        ),
        explicitRelays: outbox,
        timeout: const Duration(seconds: 5),
        cacheRead: false,
      );
      await response.future;
      final outcomes = await response.relayOutcomesDone;
      anyRelayAnswered = outcomes.values.any(
        (outcome) => outcome.status == RelayRequestStatus.eose,
      );
    }

    final event = await _cachedList(account.pubkey, kind, name: name);
    if (event == null && !anyRelayAnswered) {
      throw StateError('No relay answered the ${name ?? kind} list query');
    }
    return event;
  }

  Future<Nip01Event?> _cachedList(
    String pubkey,
    int kind, {
    String? name,
  }) async {
    return _latest(
      await _ndk.config.cache.loadEvents(
        pubKeys: [pubkey],
        kinds: [kind],
        tags: name == null
            ? null
            : {
                'd': [name],
              },
      ),
    );
  }

  static Nip01Event? _latest(List<Nip01Event> events) => events.isEmpty
      ? null
      : events.reduce((a, b) => a.createdAt > b.createdAt ? a : b);

  /// The public tags of [event], then those encrypted in its content.
  Future<List<List<String>>> _allTags(Nip01Event event, Account account) async {
    if (event.content.isEmpty) return event.tags;
    // The plaintext is kept per event id, so the signer is asked once per
    // version of the list.
    final plaintext = await _ndk.decryptedEventPayloads.loadOrDecrypt(
      event: event,
      viewerPubKey: account.pubkey,
      scheme: DecryptedPayloadScheme.nip44,
      decrypt: () => account.signer.decryptNip44(
        ciphertext: event.content,
        senderPubKey: account.pubkey,
      ),
    );
    return [...event.tags, ..._decodeTags(plaintext!)];
  }

  /// Throws a [FormatException] when [plaintext] is not a JSON list.
  static List<List<String>> _decodeTags(String plaintext) {
    final tags = jsonDecode(plaintext);
    if (tags is! List) throw FormatException('Not a list of tags', plaintext);
    return [
      for (final tag in tags)
        if (tag is List) tag.whereType<String>().toList(),
    ];
  }

  /// Publishes [tags], encrypted in the content, as the whole [kind] list of
  /// [account] to its outbox relays.
  Future<void> publishPrivateTags(
    Account account, {
    required int kind,
    required List<List<String>> tags,
    String? name,
  }) async {
    final previous = await _cachedList(account.pubkey, kind, name: name);
    final plaintext = jsonEncode(tags);
    final signed = await account.signer.sign(
      Nip01Event(
        pubKey: account.pubkey,
        kind: kind,
        // Two versions of the same second would tie, and NIP-01 would keep the
        // lowest id.
        createdAt: max(
          DateTime.now().millisecondsSinceEpoch ~/ 1000,
          (previous?.createdAt ?? 0) + 1,
        ),
        tags: [
          if (name != null) ['d', name],
        ],
        content: (await account.signer.encryptNip44(
          plaintext: plaintext,
          recipientPubKey: account.pubkey,
        ))!,
      ),
    );
    await _ndk.config.cache.saveEvent(signed);
    // Reading back the version just written then never asks the signer.
    await _ndk.decryptedEventPayloads.loadOrDecrypt(
      event: signed,
      viewerPubKey: account.pubkey,
      scheme: DecryptedPayloadScheme.nip44,
      decrypt: () async => plaintext,
    );
    await GetIt.I<OfflineBroadcast>().broadcast(
      signed,
      relaySet: UrlSet.outbox(account.pubkey),
      pubkey: account.pubkey,
    );
  }

  /// Get the user's Blossom server list
  Future<List<String>> getBlossomServers() async {
    final pubkey = _ndk.accounts.getPublicKey();
    if (pubkey == null) return [];

    final servers = await _ndk.blossomUserServerList.getUserServerList(
      pubkeys: [pubkey],
    );

    return servers ?? [];
  }

  /// Get the user's Blossom inbox server list (kind 11708) from local cache
  Future<List<String>> getBlossomInboxServers() async {
    final pubkey = _ndk.accounts.getPublicKey();
    if (pubkey == null) return [];

    final events = await _ndk.config.cache.loadEvents(
      pubKeys: [pubkey],
      kinds: [blossomInboxServerListKind],
    );
    if (events.isEmpty) return [];

    final latestEvent = events.reduce(
      (a, b) => a.createdAt > b.createdAt ? a : b,
    );
    return [
      for (final tag in latestEvent.tags)
        if (tag.length > 1 && tag[0] == 'server') tag[1],
    ];
  }

  /// Get the user's NIP-65 relay list (kind 10002)
  Future<Map<String, ReadWriteMarker>> getNip65Relays() async {
    final pubkey = _ndk.accounts.getPublicKey();
    if (pubkey == null) return {};

    final userRelayList = await _ndk.userRelayLists.getSingleUserRelayList(
      pubkey,
    );

    return userRelayList?.relays ?? {};
  }

  /// Mail coverage of the sync engine on the DM relays.
  Future<List<EmailSyncStatus>> getEmailSyncStatus() async {
    final pubkey = _ndk.accounts.getPublicKey();
    if (pubkey == null) return [];

    final dmRelays = await getDmRelays();

    // Must match nostr_mail's emailFilter, the engine files coverage under its
    // fingerprint.
    final states = await GetIt.I<SyncEngine>().coverageOfFilter(
      ndk_filter.Filter(kinds: [GiftWrap.kGiftWrapEventkind], pTags: [pubkey]),
      authPubkey: pubkey,
    );

    return states
        .where((state) => state.coverage.isNotEmpty)
        .where((state) => dmRelays.isEmpty || dmRelays.contains(state.relayUrl))
        .map(
          (state) => EmailSyncStatus(
            relayUrl: state.relayUrl,
            oldest: state.coverage.first.from,
            newest: state.coverage.last.to,
          ),
        )
        .toList();
  }

  // Email read/unread status methods using NIP-32 labels

  /// Check if an email is marked as read
  Future<bool> isEmailRead(String emailId) => client.isRead(emailId);

  /// Mark an email as read by adding 'state:read' label
  Future<void> markEmailAsRead(String emailId) => client.markAsRead(emailId);

  /// Mark an email as unread by removing 'state:read' label
  Future<void> markEmailAsUnread(String emailId) =>
      client.markAsUnread(emailId);
}
