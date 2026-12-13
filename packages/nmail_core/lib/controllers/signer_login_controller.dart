import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:ndk/ndk.dart';
import 'package:ndk_flutter/ndk_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

/// Logs in through an external signer: a NIP-07 browser extension, a NIP-55
/// signer app, or a NIP-46 signer paired by Nostr Connect.
class SignerLoginController extends ChangeNotifier {
  static final _extensionInstallUrl = Uri.parse(
    'https://chromewebstore.google.com/detail/nos2x/kpgefcfmnafjgpblomihpgmejjdanjjp',
  );
  static final _signerAppInstallUrl = Uri.parse(
    'https://github.com/greenart7c3/Amber',
  );

  bool isWaiting = false;
  bool _isDisposed = false;

  Ndk get _ndk => GetIt.I<Ndk>();

  bool get hasExtension => Nip07EventSigner().canSign();

  @override
  void dispose() {
    _isDisposed = true;
    super.dispose();
  }

  /// Each method returns true once an account is logged in and saved.
  Future<bool> logInWithExtension() => _logIn(() async {
    final signer = Nip07EventSigner();
    if (!signer.canSign()) {
      await launchUrl(_extensionInstallUrl);
      return null;
    }
    await signer.getPublicKeyAsync();
    return signer;
  });

  Future<bool> logInWithSignerApp() => _logIn(() async {
    const app = Nip55Signer();
    if (!await app.isAppInstalled()) {
      await launchUrl(_signerAppInstallUrl);
      return null;
    }
    final result = await app.login();
    if (result == null) return null;
    return Nip55EventSigner(
      publicKey: result.pubkey,
      // Pinned so later requests can go to the same app silently.
      nip55Signer: Nip55Signer(package: result.package),
    );
  });

  Future<bool> logInWithNostrConnect(Future<EventSigner?> Function() pair) =>
      _logIn(pair);

  Future<bool> _logIn(Future<EventSigner?> Function() connect) async {
    if (isWaiting) return false;
    isWaiting = true;
    notifyListeners();

    try {
      final signer = await connect();
      if (signer == null) return false;
      final pubkey = signer.getPublicKey();
      if (_ndk.accounts.hasAccount(pubkey)) {
        _ndk.accounts.switchAccount(pubkey: pubkey);
      } else {
        _ndk.accounts.loginExternalSigner(signer: signer);
      }
      await GetIt.I<NdkFlutter>().saveAccountsState();
      return true;
    } catch (_) {
      // The user declined in their signer.
      return false;
    } finally {
      if (!_isDisposed) {
        isWaiting = false;
        notifyListeners();
      }
    }
  }
}
