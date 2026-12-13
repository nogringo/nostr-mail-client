import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:nmail_core/controllers/signer_login_controller.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/widgets/controller_builder.dart';
import 'show_nostr_connect_dialog.dart';

/// Login through an external signer: browser extension on web, signer app on
/// Android, Nostr Connect everywhere.
class SignerLogin extends StatelessWidget {
  const SignerLogin({super.key, required this.onLoggedIn});

  final Future<void> Function() onLoggedIn;

  // NIP-55 intents can't run in a browser, even on Android.
  static bool get _canUseSignerApp =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return ControllerBuilder(
      create: SignerLoginController.new,
      builder: (context, controller) {
        final isWaiting = controller.isWaiting;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 8,
          children: [
            if (kIsWeb)
              OutlinedButton.icon(
                onPressed: isWaiting
                    ? null
                    : () => _logIn(controller.logInWithExtension),
                icon: const Icon(Icons.extension_outlined),
                label: Text(
                  controller.hasExtension
                      ? l.authLogInWithExtension
                      : l.authInstallExtension,
                ),
              ),
            if (_canUseSignerApp)
              OutlinedButton.icon(
                onPressed: isWaiting
                    ? null
                    : () => _logIn(controller.logInWithSignerApp),
                icon: const Icon(Icons.key_outlined),
                label: Text(l.authLogInWithSignerApp),
              ),
            OutlinedButton.icon(
              onPressed: isWaiting
                  ? null
                  : () => _logIn(
                      () => controller.logInWithNostrConnect(
                        () => showNostrConnectDialog(context),
                      ),
                    ),
              icon: const Icon(Icons.qr_code_2),
              label: Text(l.authLogInWithNostrConnect),
            ),
          ],
        );
      },
    );
  }

  Future<void> _logIn(Future<bool> Function() logInWithSigner) async {
    if (await logInWithSigner()) await onLoggedIn();
  }
}
