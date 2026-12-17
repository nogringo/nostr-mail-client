import 'package:flutter/material.dart';
import 'package:nmail_core/controllers/compose_controller.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/models/send_mode.dart';
import 'package:nmail_core/utils/schedule_picker.dart';
import 'package:nmail_core/views/compose/widgets/send_mode_menu_item.dart';
import 'package:nmail_core/views/shared/layout_constants.dart';
import 'package:nmail_core/widgets/closes_menu_on_back.dart';

/// Material 3 split button: Send, then a menu to schedule or to send in
/// another mode.
class SendButtonMenu extends StatelessWidget {
  const SendButtonMenu({
    super.key,
    required this.controller,
    this.alignMenuToEnd = false,
  });

  final ComposeController controller;

  /// Ends the menu under the arrow instead of starting it under Send.
  final bool alignMenuToEnd;

  static const _outerRadius = Radius.circular(20);
  static const _innerRadius = Radius.circular(4);
  static const _menuWidth = 320.0;
  static const _menuGap = 4.0;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final isSending = controller.isSending;

    return MenuAnchor(
      // A fixed width lets the menu end under the arrow and wraps descriptions.
      crossAxisUnconstrained: false,
      alignmentOffset: Offset(alignMenuToEnd ? -_menuWidth : 0, _menuGap),
      style: MenuStyle(
        alignment: alignMenuToEnd
            ? AlignmentDirectional.bottomEnd
            : AlignmentDirectional.bottomStart,
        fixedSize: const WidgetStatePropertyAll(Size.fromWidth(_menuWidth)),
        elevation: const WidgetStatePropertyAll(0),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(LayoutConstants.borderRadius),
            side: BorderSide(color: colorScheme.outlineVariant),
          ),
        ),
      ),
      menuChildren: [
        if (controller.scheduledAt == null) ...[
          MenuItemButton(
            leadingIcon: const Icon(Icons.schedule),
            onPressed: () => pickScheduleTime(context, controller),
            child: Text(l.composeScheduleSend),
          ),
          const Divider(),
        ],
        for (final mode in SendMode.values)
          if (mode != controller.sendMode)
            SendModeMenuItem(controller: controller, mode: mode),
      ],
      builder: (context, menu, _) => ClosesMenuOnBack(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 2,
          children: [
            FilledButton(
              style: FilledButton.styleFrom(
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.horizontal(
                    left: _outerRadius,
                    right: _innerRadius,
                  ),
                ),
              ),
              onPressed: isSending ? null : () => controller.firstSend(),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Visibility(
                    visible: !isSending,
                    maintainSize: true,
                    maintainAnimation: true,
                    maintainState: true,
                    child: Text(
                      controller.scheduledAt != null
                          ? l.composeScheduleSend
                          : l.composeSend,
                    ),
                  ),
                  Visibility(
                    visible: isSending,
                    child: const SizedBox.square(
                      dimension: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  ),
                ],
              ),
            ),
            IconButton.filled(
              style: IconButton.styleFrom(
                // M3 icon buttons ignore the theme density, unlike FilledButton.
                visualDensity: Theme.of(context).visualDensity,
                // Otherwise an app bar paints it in its actions' icon color.
                foregroundColor: colorScheme.onPrimary,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.horizontal(
                    left: _innerRadius,
                    right: _outerRadius,
                  ),
                ),
              ),
              onPressed: isSending
                  ? null
                  : () => menu.isOpen ? menu.close() : menu.open(),
              icon: const Icon(Icons.arrow_drop_down),
              tooltip: l.composeMoreSendOptions,
            ),
          ],
        ),
      ),
    );
  }
}
