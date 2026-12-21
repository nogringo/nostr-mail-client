import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import 'package:nmail_core/controllers/settings_controller.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/utils/segmented_list_shape.dart';
import 'package:nmail_core/utils/toast_helper.dart';

class PreferNostrTile extends StatelessWidget {
  const PreferNostrTile({super.key, required this.index, required this.count});

  final int index;
  final int count;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final settings = GetIt.I<SettingsController>();

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: segmentedListGap / 2,
      ),
      child: ListenableBuilder(
        listenable: Listenable.merge([
          settings.preferNostr,
          settings.isSavingPreferNostr,
        ]),
        builder: (context, _) {
          final preferNostr = settings.preferNostr.value;
          final canChange =
              preferNostr != null && !settings.isSavingPreferNostr.value;
          return Material(
            type: MaterialType.transparency,
            child: SwitchListTile(
              tileColor: colorScheme.surfaceContainerHigh,
              shape: segmentedListShape(index: index, count: count),
              minTileHeight: 72,
              secondary: const Icon(Icons.move_to_inbox_outlined),
              title: Text(l.settingsPreferNostr),
              subtitle: Text(l.settingsPreferNostrSubtitle),
              value: preferNostr ?? false,
              onChanged: canChange ? (value) => _set(context, value) : null,
            ),
          );
        },
      ),
    );
  }

  Future<void> _set(BuildContext context, bool value) async {
    final l = AppLocalizations.of(context);
    try {
      await GetIt.I<SettingsController>().setPreferNostr(value);
    } catch (_) {
      if (context.mounted) {
        ToastHelper.error(context, l.settingsPreferNostrSaveFailed);
      }
    }
  }
}
