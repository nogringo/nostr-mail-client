import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';

import 'package:nmail_core/app/routes/app_routes.dart';
import 'package:nmail_core/controllers/auth_controller.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/utils/nostr_utils.dart';
import 'package:nmail_core/widgets/nostr_avatar.dart';
import 'package:nmail_core/widgets/nostr_display_name.dart';
import 'account_menu_header.dart';
import 'confirm_logout.dart';

/// The account menu on a phone.
Future<void> showAccountSheet(BuildContext context) {
  final auth = GetIt.I<AuthController>();

  return showModalBottomSheet(
    context: context,
    useSafeArea: true,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (sheetContext) {
      // Actions run from the page's context, which outlives the sheet.
      void closeThen(VoidCallback action) {
        Navigator.pop(sheetContext);
        action();
      }

      return _AccountSheet(
        onEditProfile: () => closeThen(() => context.go(AppRoutes.profile)),
        onSwitchAccount: (pubkey) =>
            closeThen(() => auth.switchAccount(pubkey)),
        onAddAccount: () => closeThen(() => context.go(AppRoutes.addAccount)),
        onLogout: () => closeThen(() => confirmLogout(context)),
      );
    },
  );
}

class _AccountSheet extends StatelessWidget {
  const _AccountSheet({
    required this.onEditProfile,
    required this.onSwitchAccount,
    required this.onAddAccount,
    required this.onLogout,
  });

  final VoidCallback onEditProfile;
  final ValueChanged<String> onSwitchAccount;
  final VoidCallback onAddAccount;
  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final auth = GetIt.I<AuthController>();

    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AccountMenuHeader(
                    onEditProfile: onEditProfile,
                    nameStyle: Theme.of(context).textTheme.titleLarge,
                  ),
                  const Divider(height: 1),
                  ListenableBuilder(
                    listenable: Listenable.merge([
                      auth.activePubkey,
                      auth.accountPubkeys,
                    ]),
                    builder: (context, _) => Column(
                      children: [
                        for (final pubkey in auth.otherAccountPubkeys)
                          ListTile(
                            leading: NostrAvatar(pubkey: pubkey, radius: 20),
                            title: NostrDisplayName(pubkey: pubkey),
                            subtitle: Text(shortNpub(pubkey)),
                            onTap: () => onSwitchAccount(pubkey),
                          ),
                      ],
                    ),
                  ),
                  ListTile(
                    leading: const _LeadingIcon(Icons.person_add_outlined),
                    title: Text(l.inboxAddAccount),
                    onTap: onAddAccount,
                  ),
                ],
              ),
            ),
          ),
          const Divider(height: 1),
          _CopyNpubTile(),
          const Divider(height: 1),
          ListTile(
            leading: _LeadingIcon(Icons.logout, color: colorScheme.error),
            title: Text(
              l.inboxLogout,
              style: TextStyle(color: colorScheme.error),
            ),
            onTap: onLogout,
          ),
        ],
      ),
    );
  }
}

/// As wide as the account avatars, so that every title lines up.
class _LeadingIcon extends StatelessWidget {
  const _LeadingIcon(this.icon, {this.color});

  final IconData icon;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: 40,
      child: Center(child: Icon(icon, color: color)),
    );
  }
}

class _CopyNpubTile extends StatelessWidget {
  _CopyNpubTile();

  final _copied = ValueNotifier(false);

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final auth = GetIt.I<AuthController>();

    return ListenableBuilder(
      listenable: Listenable.merge([auth.activeNpub, _copied]),
      builder: (context, _) {
        final npub = auth.currentNpub;
        return ListTile(
          leading: _LeadingIcon(_copied.value ? Icons.check : Icons.copy),
          title: Text(l.inboxCopyNpub),
          onTap: npub == null ? null : () => _copy(npub),
        );
      },
    );
  }

  void _copy(String npub) {
    Clipboard.setData(ClipboardData(text: npub));
    _copied.value = true;
    Future.delayed(const Duration(seconds: 2), () => _copied.value = false);
  }
}
