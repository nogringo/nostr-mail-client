import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import 'package:nmail_core/controllers/settings_controller.dart';
import 'package:nmail_core/controllers/silent_scheduler_dvms_controller.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/models/scheduler_dvm.dart';
import 'package:nmail_core/utils/toast_helper.dart';
import 'package:nmail_core/widgets/controller_builder.dart';
import 'hosting_add_tile.dart';
import 'recommendation_chips.dart';
import 'scheduler_dvm_dialog.dart';
import 'scheduler_dvm_tile.dart';
import 'settings_group.dart';
import 'settings_section_header.dart';

class SchedulerDvmsSection extends StatelessWidget {
  const SchedulerDvmsSection({super.key});

  @override
  Widget build(BuildContext context) => ControllerBuilder(
    create: SilentSchedulerDvmsController.new,
    builder: (context, silentDvms) => _build(context, silentDvms.pubkeys),
  );

  Widget _build(BuildContext context, Set<String> silentDvms) {
    final l = AppLocalizations.of(context);
    final settings = GetIt.I<SettingsController>();

    return ListenableBuilder(
      listenable: Listenable.merge([
        settings.schedulerDvms,
        settings.isSavingSchedulerDvms,
      ]),
      builder: (context, _) {
        final dvms = settings.schedulerDvms.value;
        final isSaving = settings.isSavingSchedulerDvms.value;
        final hasOnlyDefault = dvms.length == 1 && dvms.single.isDefault;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SettingsSectionHeader(
              title: l.settingsSchedulerDvms,
              description: l.settingsSchedulerDvmsDescription,
            ),
            SettingsGroup(
              rows: [
                for (final dvm in dvms)
                  (index, count) => SchedulerDvmTile(
                    dvm: dvm,
                    index: index,
                    count: count,
                    isSilent: silentDvms.contains(dvm.pubkey),
                    isRemovable: !hasOnlyDefault,
                    onRemove: isSaving
                        ? null
                        : () =>
                              _save(context, settings.removeSchedulerDvm(dvm)),
                  ),
                (index, count) => HostingAddTile(
                  label: l.settingsSchedulerDvmAdd,
                  index: index,
                  count: count,
                  onTap: isSaving ? null : () => _add(context, settings),
                ),
              ],
            ),
            RecommendationChips(
              recommendations: [SchedulerDvm.byDefault.pubkey],
              isAlreadyAdded: (_) =>
                  isSaving || dvms.any((dvm) => dvm.isDefault),
              onAdd: (_) => _save(
                context,
                settings.addSchedulerDvm(SchedulerDvm.byDefault),
              ),
              formatLabel: (_) => l.settingsSchedulerDvmDefault,
            ),
          ],
        );
      },
    );
  }

  Future<void> _add(BuildContext context, SettingsController settings) async {
    final controller = TextEditingController();
    ModalRoute<Object?>? route;
    final dvm = await showDialog<SchedulerDvm>(
      context: context,
      builder: (dialogContext) {
        route = ModalRoute.of(dialogContext);
        return SchedulerDvmDialog(controller: controller);
      },
    );
    // The dialog still rebuilds while it animates out.
    route?.completed.then((_) => controller.dispose());
    if (dvm == null || !context.mounted) return;
    await _save(context, settings.addSchedulerDvm(dvm));
  }

  Future<void> _save(BuildContext context, Future<void> change) async {
    final l = AppLocalizations.of(context);
    try {
      await change;
    } catch (_) {
      if (context.mounted) {
        ToastHelper.error(context, l.settingsSchedulerDvmSaveFailed);
      }
    }
  }
}
