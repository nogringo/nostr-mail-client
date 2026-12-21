import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:ndk/ndk.dart';

import 'package:nmail_core/services/nostr_mail_service.dart';

class PrivateRelaysController extends ChangeNotifier {
  PrivateRelaysController() {
    loadData();
  }

  List<String>? originalPrivateRelays;
  List<String>? privateRelays;
  final Set<String> markedForDeletion = {};
  bool isLoading = true;
  bool hasLoadFailed = false;
  bool isSaving = false;
  bool _isDisposed = false;

  bool get hasChanges {
    if (originalPrivateRelays == null || privateRelays == null) return false;
    return markedForDeletion.isNotEmpty ||
        !listEquals(originalPrivateRelays, privateRelays);
  }

  Future<void> loadData() async {
    try {
      final relays = await GetIt.I<NostrMailService>().getPrivateRelays();
      if (_isDisposed) return;
      originalPrivateRelays = List.from(relays);
      privateRelays = List.from(relays);
    } catch (_) {
      if (_isDisposed) return;
      hasLoadFailed = true;
    }
    isLoading = false;
    notifyListeners();
  }

  void addRelay(String relay) {
    if (privateRelays == null || privateRelays!.contains(relay)) return;
    privateRelays!.add(relay);
    notifyListeners();
  }

  void reorder(int oldIndex, int newIndex) {
    if (privateRelays == null) return;
    privateRelays!.insert(newIndex, privateRelays!.removeAt(oldIndex));
    notifyListeners();
  }

  void toggleRelayDeletion(String relayUrl) {
    if (markedForDeletion.contains(relayUrl)) {
      markedForDeletion.remove(relayUrl);
    } else {
      markedForDeletion.add(relayUrl);
    }
    notifyListeners();
  }

  void discardChanges() {
    if (originalPrivateRelays == null) return;
    privateRelays = List.from(originalPrivateRelays!);
    markedForDeletion.clear();
    notifyListeners();
  }

  Future<void> saveChanges() async {
    if (!hasChanges || isSaving) return;
    isSaving = true;
    notifyListeners();
    try {
      final relaysToSave = privateRelays!
          .where((relay) => !markedForDeletion.contains(relay))
          .toList();

      await GetIt.I<NostrMailService>().publishPrivateTags(
        GetIt.I<Ndk>().accounts.getLoggedAccount()!,
        kind: privateRelayListKind,
        tags: [
          for (final relay in relaysToSave) ['relay', relay],
        ],
      );
      if (_isDisposed) return;

      privateRelays = relaysToSave;
      originalPrivateRelays = List.from(relaysToSave);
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
