import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import 'package:nmail_core/controllers/auth_controller.dart';
import 'package:nmail_core/utils/nostr_utils.dart';
import 'package:nmail_core/widgets/nostr_avatar.dart';
import 'package:nmail_core/widgets/nostr_display_name.dart';

class AccountSwitcherMenuSection extends StatelessWidget {
  const AccountSwitcherMenuSection({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = GetIt.I<AuthController>();
    return ListenableBuilder(
      listenable: Listenable.merge([auth.activePubkey, auth.accountPubkeys]),
      builder: (context, _) {
        final otherPubkeys = auth.otherAccountPubkeys;
        if (otherPubkeys.isEmpty) return const SizedBox.shrink();
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final pubkey in otherPubkeys) _AccountMenuItem(pubkey: pubkey),
          ],
        );
      },
    );
  }
}

class _AccountMenuItem extends StatelessWidget {
  const _AccountMenuItem({required this.pubkey});

  final String pubkey;

  @override
  Widget build(BuildContext context) {
    final auth = GetIt.I<AuthController>();
    final theme = Theme.of(context);
    return MenuItemButton(
      leadingIcon: NostrAvatar(pubkey: pubkey, radius: 12),
      onPressed: () => auth.switchAccount(pubkey),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          NostrDisplayName(pubkey: pubkey),
          Text(
            shortNpub(pubkey),
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
