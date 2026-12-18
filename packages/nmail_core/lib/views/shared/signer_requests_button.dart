import 'package:flutter/material.dart';

import 'package:nmail_core/controllers/signer_requests_controller.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/models/account_signer_kind.dart';
import 'package:nmail_core/models/signer_request_action.dart';
import 'package:nmail_core/utils/responsive_helper.dart';
import 'package:nmail_core/widgets/closes_menu_on_back.dart';
import 'package:nmail_core/widgets/controller_builder.dart';
import 'layout_constants.dart';

/// Counts the requests waiting on the account's external signer and opens a
/// menu to cancel them. Takes no space until one has waited for a moment.
class SignerRequestsButton extends StatelessWidget {
  /// For an app bar.
  const SignerRequestsButton({super.key, this.hideOnWideScreens = true})
    : _inRail = false;

  /// For the left rail, with the menu opening beside it.
  const SignerRequestsButton.rail({super.key})
    : hideOnWideScreens = false,
      _inRail = true;

  /// Wide screens show the button in the left rail. Pass false on a screen
  /// outside the shell, which has none.
  final bool hideOnWideScreens;

  final bool _inRail;

  @override
  Widget build(BuildContext context) {
    if (hideOnWideScreens && ResponsiveHelper.isNotMobile(context)) {
      return const SizedBox.shrink();
    }

    return ControllerBuilder(
      create: SignerRequestsController.new,
      builder: (context, controller) {
        // Dropping the anchor also closes its menu once the last request ends.
        if (!controller.isOverdue) return const SizedBox.shrink();

        final l = AppLocalizations.of(context);
        final colorScheme = Theme.of(context).colorScheme;

        return MenuAnchor(
          alignmentOffset: _inRail
              ? const Offset(LayoutConstants.railWidth - 8, -44)
              : null,
          style: MenuStyle(
            elevation: const WidgetStatePropertyAll(0),
            shape: WidgetStatePropertyAll(
              RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  LayoutConstants.borderRadius,
                ),
                side: BorderSide(color: colorScheme.outlineVariant),
              ),
            ),
          ),
          menuChildren: [
            _Header(kind: controller.signerKind),
            const Divider(height: 1),
            for (final MapEntry(key: action, value: count)
                in controller.countsByAction.entries)
              _ActionRow(
                action: action,
                count: count,
                onCancel: () => controller.cancel(action),
              ),
          ],
          builder: (context, menuController, _) => ClosesMenuOnBack(
            child: IconButton(
              onPressed: () => _toggle(context, menuController),
              tooltip: l.signerRequestsWaiting(controller.count),
              icon: Badge.count(
                count: controller.count,
                backgroundColor: colorScheme.primary,
                textColor: colorScheme.onPrimary,
                child: const Icon(Icons.pending_actions_outlined),
              ),
            ),
          ),
        );
      },
    );
  }

  /// MenuAnchor pushes an overflowing menu flush against the screen edge, so
  /// an app bar's menu opens 8 away from it.
  void _toggle(BuildContext context, MenuController menu) {
    if (menu.isOpen) return menu.close();
    if (_inRail) return menu.open();

    const margin = 8.0;
    final anchor = context.findRenderObject()! as RenderBox;
    final overlay =
        Overlay.of(context).context.findRenderObject()! as RenderBox;
    final anchorLeft = anchor.localToGlobal(Offset.zero, ancestor: overlay).dx;
    final menuLeft = switch (Directionality.of(context)) {
      TextDirection.ltr =>
        overlay.size.width - margin - LayoutConstants.accountMenuWidth,
      TextDirection.rtl => margin,
    };
    menu.open(position: Offset(menuLeft - anchorLeft, anchor.size.height));
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.kind});

  final AccountSignerKind kind;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Container(
      width: LayoutConstants.accountMenuWidth,
      // The menu already pads its top by 8.
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l.signerRequestsTitle, style: theme.textTheme.titleSmall),
          const SizedBox(height: 4),
          Text(
            l.signerRequestsHint(kind.name),
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionRow extends StatelessWidget {
  const _ActionRow({
    required this.action,
    required this.count,
    required this.onCancel,
  });

  final SignerRequestAction action;
  final int count;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);

    return MergeSemantics(
      child: Container(
        width: LayoutConstants.accountMenuWidth,
        padding: const EdgeInsets.fromLTRB(16, 4, 8, 4),
        child: Row(
          children: [
            Icon(
              switch (action) {
                SignerRequestAction.sign => Icons.draw_outlined,
                SignerRequestAction.encrypt => Icons.lock_outline,
                SignerRequestAction.decrypt => Icons.lock_open_outlined,
                SignerRequestAction.connect => Icons.link,
              },
              size: 20,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(switch (action) {
                SignerRequestAction.sign => l.signerRequestsSign(count),
                SignerRequestAction.encrypt => l.signerRequestsEncrypt(count),
                SignerRequestAction.decrypt => l.signerRequestsDecrypt(count),
                SignerRequestAction.connect => l.signerRequestsConnect(count),
              }),
            ),
            TextButton(onPressed: onCancel, child: Text(l.actionCancel)),
          ],
        ),
      ),
    );
  }
}
