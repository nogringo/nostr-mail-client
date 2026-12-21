import 'package:broadcast_queue_shim_for_ndk/broadcast_queue_shim_for_ndk.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:ndk/entities.dart';
import 'package:ndk/ndk.dart';

import 'package:nmail_core/config/nostr_config.dart';
import 'package:nmail_core/services/nostr_mail_service.dart';

class Nip65RelaysController extends ChangeNotifier {
  Nip65RelaysController() {
    loadData();
  }

  Map<String, ReadWriteMarker>? originalRelays;
  Map<String, ReadWriteMarker>? relays;
  final Set<String> markedForDeletion = {};
  bool isLoading = true;
  bool isSaving = false;
  bool _isDisposed = false;

  bool get hasChanges {
    if (originalRelays == null || relays == null) return false;
    return markedForDeletion.isNotEmpty ||
        !listEquals([...originalRelays!.keys], [...relays!.keys]) ||
        !mapEquals(originalRelays, relays);
  }

  Future<void> loadData() async {
    final nostrMailService = GetIt.I<NostrMailService>();
    final nip65Relays = await nostrMailService.getNip65Relays();
    if (_isDisposed) return;

    originalRelays = Map.from(nip65Relays);
    relays = Map.from(nip65Relays);
    isLoading = false;
    notifyListeners();
  }

  void addRelay(String relay, ReadWriteMarker marker) {
    if (relays == null || relays!.containsKey(relay)) return;
    relays![relay] = marker;
    notifyListeners();
  }

  void addRecommendedRelay(String relay) {
    addRelay(relay, ReadWriteMarker.readWrite);
  }

  void reorder(int oldIndex, int newIndex) {
    if (relays == null) return;
    final entries = relays!.entries.toList();
    entries.insert(newIndex, entries.removeAt(oldIndex));
    relays = Map.fromEntries(entries);
    notifyListeners();
  }

  bool canToggleDeletion(String relayUrl) {
    if (markedForDeletion.contains(relayUrl)) return true;
    final kept = relays?.keys.where((r) => !markedForDeletion.contains(r));
    return (kept?.length ?? 0) > 1;
  }

  void toggleRelayDeletion(String relayUrl) {
    if (!canToggleDeletion(relayUrl)) return;
    if (markedForDeletion.contains(relayUrl)) {
      markedForDeletion.remove(relayUrl);
    } else {
      markedForDeletion.add(relayUrl);
    }
    notifyListeners();
  }

  void discardChanges() {
    if (originalRelays == null) return;
    relays = Map.from(originalRelays!);
    markedForDeletion.clear();
    notifyListeners();
  }

  void cycleMarker(String relayUrl) {
    if (relays == null || !relays!.containsKey(relayUrl)) return;
    final current = relays![relayUrl]!;
    relays![relayUrl] = switch (current) {
      ReadWriteMarker.readWrite => ReadWriteMarker.readOnly,
      ReadWriteMarker.readOnly => ReadWriteMarker.writeOnly,
      ReadWriteMarker.writeOnly => ReadWriteMarker.readWrite,
    };
    notifyListeners();
  }

  Future<void> saveChanges() async {
    if (!hasChanges || isSaving) return;
    isSaving = true;
    notifyListeners();
    try {
      final relaysToSave = Map<String, ReadWriteMarker>.from(relays!)
        ..removeWhere((key, _) => markedForDeletion.contains(key));

      final ndk = GetIt.I<Ndk>();
      final account = ndk.accounts.getLoggedAccount()!;
      final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
      final userRelayList = UserRelayList(
        pubKey: account.pubkey,
        relays: relaysToSave,
        createdAt: now,
        refreshedTimestamp: now,
      );
      final signed = await account.signer.sign(
        userRelayList.toNip65().toEvent(),
      );
      await ndk.config.cache.saveUserRelayList(userRelayList);
      // TODO: a relay added here receives only this list, so it hosts a relay
      // list pointing at itself and nothing else. Worse, rotating relays drops
      // data: add B, later remove the A that held the kind 30078, and the
      // identities and bridges are gone from the network while the local cache
      // still shows them. Republish kinds 0, 10050, 10063, 30078 and 36205 to the
      // relays added by this save (originalRelays vs relaysToSave), rebroadcasting
      // the cached signed events rather than re-signing, as `adopt()` does.
      // Not the emails: they belong to the DM relay list and moving them is a
      // migration of its own.
      await GetIt.I<OfflineBroadcast>().broadcast(
        signed,
        relaySet: UrlSet.union([
          UrlSet.explicit(
            {
              ...NostrConfig.popularRelays,
              ...NostrConfig.discoveryRelays,
            }.toList(),
          ),
          UrlSet.outbox(account.pubkey),
        ]),
        pubkey: account.pubkey,
      );
      if (_isDisposed) return;

      relays = relaysToSave;
      originalRelays = Map.from(relaysToSave);
      markedForDeletion.clear();
    } finally {
      if (!_isDisposed) {
        isSaving = false;
        notifyListeners();
      }
    }
  }

  @override
  void dispose() {
    _isDisposed = true;
    super.dispose();
  }
}
