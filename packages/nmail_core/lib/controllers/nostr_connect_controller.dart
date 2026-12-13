import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:ndk/ndk.dart';

import 'package:nmail_core/config/nostr_config.dart';

/// Waits for a NIP-46 signer to scan a `nostrconnect://` URL, then hands its
/// signer to [onPaired].
class NostrConnectController extends ChangeNotifier {
  NostrConnectController({required this.onPaired}) {
    _pair();
  }

  final void Function(EventSigner signer) onPaired;

  final _nostrConnect = NostrConnect(
    relays: NostrConfig.nostrConnectRelays,
    clientMetadata: NostrConfig.nip46ClientMetadata,
  );

  bool hasFailed = false;
  bool hasCopiedUrl = false;

  bool _isDisposed = false;
  Timer? _copiedTimer;

  String get url => _nostrConnect.nostrConnectURL;

  Bunkers get _bunkers => GetIt.I<Ndk>().bunkers;

  @override
  void dispose() {
    _isDisposed = true;
    _copiedTimer?.cancel();
    super.dispose();
  }

  Future<void> copyUrl() async {
    await Clipboard.setData(ClipboardData(text: url));
    if (_isDisposed) return;
    hasCopiedUrl = true;
    notifyListeners();
    _copiedTimer?.cancel();
    _copiedTimer = Timer(const Duration(seconds: 2), () {
      hasCopiedUrl = false;
      notifyListeners();
    });
  }

  // ndk can't cancel the wait, so a pairing that ends after dispose is dropped.
  Future<void> _pair() async {
    try {
      final connection = await _bunkers.connectWithNostrConnect(_nostrConnect);
      if (_isDisposed) return;
      if (connection == null) throw StateError('No signer paired');
      final signer = _bunkers.createSigner(connection);
      await signer.getPublicKeyAsync();
      if (_isDisposed) return;
      onPaired(signer);
    } catch (_) {
      if (_isDisposed) return;
      hasFailed = true;
      notifyListeners();
    }
  }
}
