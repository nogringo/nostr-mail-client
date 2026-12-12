import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import '../../../controllers/settings_controller.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/utils/segmented_list_shape.dart';

/// One theme mode choice. The check marks the picked row without relying on
/// colour alone.
class ThemeModeTile extends StatelessWidget {
  const ThemeModeTile({
    super.key,
    required this.mode,
    required this.index,
    required this.count,
  });

  final ThemeMode mode;
  final int index;
  final int count;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final controller = GetIt.I<SettingsController>();

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: segmentedListGap / 2,
      ),
      child: ValueListenableBuilder(
        valueListenable: controller.themeMode,
        builder: (context, themeMode, _) {
          final isSelected = themeMode == mode;
          return Material(
            type: MaterialType.transparency,
            child: ListTile(
              selected: isSelected,
              tileColor: colorScheme.surfaceContainerHigh,
              selectedTileColor: colorScheme.secondaryContainer,
              selectedColor: colorScheme.onSecondaryContainer,
              shape: segmentedListShape(
                index: index,
                count: count,
                isSelected: isSelected,
              ),
              minTileHeight: 56,
              leading: Icon(switch (mode) {
                ThemeMode.system => Icons.brightness_auto,
                ThemeMode.light => Icons.light_mode,
                ThemeMode.dark => Icons.dark_mode,
              }),
              title: Text(switch (mode) {
                ThemeMode.system => l.settingsThemeAuto,
                ThemeMode.light => l.settingsThemeLight,
                ThemeMode.dark => l.settingsThemeDark,
              }),
              trailing: isSelected ? const Icon(Icons.check) : null,
              onTap: isSelected ? null : () => controller.setThemeMode(mode),
            ),
          );
        },
      ),
    );
  }
}
