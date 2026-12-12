import 'package:broadcast_queue_shim_for_ndk/broadcast_queue_shim_for_ndk.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:ndk/ndk.dart';

import 'package:nmail_core/services/nostr_mail_service.dart';

class BlossomServersController extends ChangeNotifier {
  BlossomServersController() {
    loadData();
  }

  int get listKind => blossomServerListKind;

  Future<List<String>> fetchServers() =>
      GetIt.I<NostrMailService>().getBlossomServers();

  List<String>? originalServers;
  List<String>? servers;
  final Set<String> markedForDeletion = {};
  bool isLoading = true;
  bool isSaving = false;
  bool _isDisposed = false;

  bool get hasChanges {
    if (originalServers == null || servers == null) return false;
    return markedForDeletion.isNotEmpty ||
        !listEquals(originalServers, servers);
  }

  Future<void> loadData() async {
    final blossomServers = await fetchServers();
    if (_isDisposed) return;

    originalServers = List.from(blossomServers);
    servers = List.from(blossomServers);
    isLoading = false;
    notifyListeners();
  }

  void addServer(String server) {
    if (servers == null || servers!.contains(server)) return;
    servers!.add(server);
    notifyListeners();
  }

  void reorder(int oldIndex, int newIndex) {
    if (servers == null) return;
    servers!.insert(newIndex, servers!.removeAt(oldIndex));
    notifyListeners();
  }

  void toggleServerDeletion(String serverUrl) {
    if (markedForDeletion.contains(serverUrl)) {
      markedForDeletion.remove(serverUrl);
    } else {
      markedForDeletion.add(serverUrl);
    }
    notifyListeners();
  }

  void discardChanges() {
    if (originalServers == null) return;
    servers = List.from(originalServers!);
    markedForDeletion.clear();
    notifyListeners();
  }

  Future<void> saveChanges() async {
    if (!hasChanges || isSaving) return;
    isSaving = true;
    notifyListeners();
    try {
      final serversToSave = servers!
          .where((server) => !markedForDeletion.contains(server))
          .toList();

      final ndk = GetIt.I<Ndk>();
      final account = ndk.accounts.getLoggedAccount()!;
      final unsigned = Nip01Event(
        pubKey: account.pubkey,
        kind: listKind,
        tags: [
          for (final server in serversToSave) ['server', server],
        ],
        content: '',
      );
      final signed = await account.signer.sign(unsigned);
      await ndk.config.cache.saveEvent(signed);
      // Only read once the NIP-65 list has been found, so the outbox relays it
      // names are enough.
      await GetIt.I<OfflineBroadcast>().broadcast(
        signed,
        relaySet: UrlSet.outbox(account.pubkey),
        pubkey: account.pubkey,
      );
      if (_isDisposed) return;

      servers = serversToSave;
      originalServers = List.from(serversToSave);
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

/// The account's inbox servers (kind 11708), where others send it blobs.
class BlossomInboxServersController extends BlossomServersController {
  @override
  int get listKind => blossomInboxServerListKind;

  @override
  Future<List<String>> fetchServers() =>
      GetIt.I<NostrMailService>().getBlossomInboxServers();
}
