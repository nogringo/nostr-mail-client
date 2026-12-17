import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';

import 'package:nmail_core/app/routes/app_routes.dart';
import 'package:nmail_core/controllers/auth_controller.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/widgets/closes_menu_on_back.dart';
import 'account_menu_header.dart';
import 'account_switcher_section.dart';
import 'confirm_logout.dart';
import 'copy_menu_item.dart';
import 'layout_constants.dart';

class AccountMenu extends StatelessWidget {
  const AccountMenu({
    super.key,
    required this.alignmentOffset,
    required this.builder,
  });

  final Offset alignmentOffset;
  final MenuAnchorChildBuilder builder;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final auth = GetIt.I<AuthController>();

    return MenuAnchor(
      alignmentOffset: alignmentOffset,
      style: MenuStyle(
        elevation: const WidgetStatePropertyAll(0),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(LayoutConstants.borderRadius),
            side: BorderSide(color: colorScheme.outlineVariant),
          ),
        ),
      ),
      menuChildren: [
        Builder(
          builder: (menuContext) => SizedBox(
            width: LayoutConstants.accountMenuWidth,
            child: AccountMenuHeader(
              onEditProfile: () {
                MenuController.maybeOf(menuContext)?.close();
                context.go(AppRoutes.profile);
              },
            ),
          ),
        ),
        const Divider(height: 1),
        const AccountSwitcherMenuSection(),
        MenuItemButton(
          leadingIcon: const Icon(Icons.person_add_outlined),
          onPressed: () => context.go(AppRoutes.addAccount),
          child: Text(l.inboxAddAccount),
        ),
        const Divider(height: 1),
        CopyMenuItem(
          label: l.inboxCopyNpub,
          value: () => auth.currentNpub,
          listenable: auth.activeNpub,
        ),
        const Divider(height: 1),
        MenuItemButton(
          leadingIcon: Icon(Icons.logout, color: colorScheme.error),
          onPressed: () => confirmLogout(context),
          child: Text(
            l.inboxLogout,
            style: TextStyle(color: colorScheme.error),
          ),
        ),
      ],
      builder: (context, controller, child) =>
          ClosesMenuOnBack(child: builder(context, controller, child)),
    );
  }
}
