import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import '../../../controllers/auth_controller.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/services/sensitive_clipboard.dart';
import 'package:nmail_core/utils/toast_helper.dart';

class SyncCodeExplanationView extends StatelessWidget {
  final _hasCopied = ValueNotifier(false);

  SyncCodeExplanationView({super.key});

  void _copySyncCode(BuildContext context) {
    final l = AppLocalizations.of(context);
    final authController = GetIt.I<AuthController>();
    final nsec = authController.getNsec();

    if (nsec == null) {
      if (context.mounted) {
        ToastHelper.error(context, l.authUnableRetrieveCode);
      }
      return;
    }

    SensitiveClipboard.copy(nsec, label: 'sync code');
    _hasCopied.value = true;

    Future.delayed(const Duration(seconds: 2), () {
      _hasCopied.value = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l.authSyncCodeIntro,
          style: textTheme.bodyLarge,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 16),
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Icon(Icons.devices_outlined, color: colorScheme.primary),
          title: Text(l.authSyncCodeFeatureRestore),
        ),
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Icon(Icons.login_rounded, color: colorScheme.primary),
          title: Text(l.authSyncCodeFeatureLogin),
        ),
        const SizedBox(height: 16),
        Card.filled(
          margin: EdgeInsets.zero,
          color: colorScheme.errorContainer,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.warning_amber_rounded,
                  size: 20,
                  color: colorScheme.onErrorContainer,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    l.authSyncCodeWarning,
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onErrorContainer,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),
        ValueListenableBuilder(
          valueListenable: _hasCopied,
          builder: (context, hasCopied, _) => FilledButton.icon(
            onPressed: () => _copySyncCode(context),
            icon: Icon(hasCopied ? Icons.check : Icons.copy),
            label: Text(hasCopied ? l.authCopied : l.authCopySyncCode),
          ),
        ),
        const SizedBox(height: 8),
        OutlinedButton(
          onPressed: () => GetIt.I<AuthController>().continueToInbox(),
          child: Text(l.authContinueToInbox),
        ),
      ],
    );
  }
}
