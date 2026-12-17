import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';

import 'package:nmail_core/controllers/auth_controller.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'account_email_text.dart';

class AccountEmailCopyButton extends StatelessWidget {
  AccountEmailCopyButton({super.key});

  /// Fixed, unlike the default that shrinks as the text scales, so that text
  /// above can line up with the address.
  static const startPadding = 12.0;

  final _copied = ValueNotifier(false);

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final auth = GetIt.I<AuthController>();
    final colorScheme = Theme.of(context).colorScheme;

    return ListenableBuilder(
      listenable: Listenable.merge([auth.activeNpub, _copied]),
      builder: (context, _) {
        final email = auth.primaryEmail;
        if (email == null) return const SizedBox.shrink();

        return TextButton.icon(
          onPressed: () => _copy(email),
          style: TextButton.styleFrom(
            foregroundColor: colorScheme.onSurfaceVariant,
            padding: const EdgeInsetsDirectional.fromSTEB(
              startPadding,
              8,
              16,
              8,
            ),
          ),
          iconAlignment: IconAlignment.end,
          icon: Icon(
            _copied.value ? Icons.check : Icons.copy,
            semanticLabel: l.inboxCopyEmail,
          ),
          label: const AccountEmailText(),
        );
      },
    );
  }

  void _copy(String email) {
    Clipboard.setData(ClipboardData(text: email));
    _copied.value = true;
    Future.delayed(const Duration(seconds: 2), () => _copied.value = false);
  }
}
