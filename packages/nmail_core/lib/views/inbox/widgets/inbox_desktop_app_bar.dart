import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import '../../../controllers/inbox_controller.dart';
import '../../../controllers/settings_controller.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/utils/mailbox_title.dart';
import 'reading_pane_builder.dart';
import 'search_field.dart';
import 'selection_actions_bar.dart';

class InboxDesktopAppBar extends StatelessWidget {
  const InboxDesktopAppBar({super.key});

  InboxController get controller => GetIt.I<InboxController>();

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final settings = GetIt.I<SettingsController>();

    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) => LayoutBuilder(
        builder: (context, constraints) {
          final hasSelection = controller.hasSelection;
          final isSearching = controller.isSearchMode;
          final isSearchingBesidePane =
              isSearching &&
              !hasSelection &&
              ReadingPaneBuilder.isActive(context, controller.currentMailbox);

          return AppBar(
            automaticallyImplyLeading: false,
            centerTitle: false,
            titleSpacing: isSearchingBesidePane ? 8 : null,
            leading: hasSelection
                ? IconButton(
                    icon: const Icon(Icons.close),
                    tooltip: l.inboxClearSelection,
                    onPressed: controller.clearSelection,
                  )
                : null,
            title: hasSelection
                ? Text(l.inboxSelectedCount(controller.selectedIds.length))
                : isSearching
                ? ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 600),
                    child: const SearchField(),
                  )
                : Text(controller.currentMailbox.title(l)),
            actionsPadding: .only(right: 8),
            actions: [
              if (hasSelection)
                SelectionActionsBar(
                  toolbarWidth: constraints.maxWidth,
                  title: l.inboxSelectedCount(controller.selectedIds.length),
                )
              else if (!isSearchingBesidePane) ...[
                if (!isSearching)
                  IconButton(
                    icon: const Icon(Icons.search),
                    tooltip: l.inboxSearch,
                    onPressed: controller.enterSearchMode,
                  ),
                IconButton(
                  icon: controller.isSyncing
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.refresh),
                  tooltip: l.inboxSync,
                  onPressed: controller.isSyncing ? null : controller.sync,
                ),
                if (ReadingPaneBuilder.fits(context, controller.currentMailbox))
                  ValueListenableBuilder(
                    valueListenable: settings.readingPane,
                    builder: (context, hasReadingPane, _) => IconButton(
                      isSelected: hasReadingPane,
                      icon: const Icon(Icons.vertical_split_outlined),
                      selectedIcon: const Icon(Icons.vertical_split),
                      tooltip: hasReadingPane
                          ? l.inboxHideReadingPane
                          : l.inboxShowReadingPane,
                      onPressed: () => settings.setReadingPane(!hasReadingPane),
                    ),
                  ),
              ],
            ],
          );
        },
      ),
    );
  }
}
