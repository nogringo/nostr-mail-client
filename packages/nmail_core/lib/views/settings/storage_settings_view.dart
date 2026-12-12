import 'package:flutter/material.dart';

import 'package:nmail_core/controllers/storage_controller.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/utils/get_attachements.dart';
import 'package:nmail_core/utils/responsive_helper.dart';
import 'package:nmail_core/widgets/controller_builder.dart';
import 'widgets/settings_action_tile.dart';
import 'widgets/settings_group.dart';
import 'widgets/settings_section_header.dart';
import 'widgets/storage_usage_tile.dart';

class StorageSettingsView extends StatelessWidget {
  const StorageSettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return ControllerBuilder(
      create: StorageController.new,
      builder: (context, controller) {
        final usage = controller.usage;
        final freeable = usage?.freeableBytes;

        return Scaffold(
          appBar: AppBar(title: Text(l.settingsStorage)),
          body: SafeArea(
            top: false,
            child: SingleChildScrollView(
              child: ResponsiveCenter(
                maxWidth: 600,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                      child: Text(
                        l.storageIntro,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                    SettingsSectionHeader(
                      title: l.storageOnDevice,
                      description: usage == null
                          ? null
                          : l.storageTotal(formatFileSize(usage.totalBytes, l)),
                    ),
                    SettingsGroup(
                      rows: [
                        (index, count) => StorageUsageTile(
                          icon: Icons.mail_outline,
                          title: l.storageMail,
                          subtitle: l.storageMailSubtitle,
                          bytes: usage?.mail.bytes,
                          index: index,
                          count: count,
                        ),
                        (index, count) => StorageUsageTile(
                          icon: Icons.hub_outlined,
                          title: l.storageNostrEvents,
                          subtitle: l.storageNostrEventsSubtitle,
                          bytes: usage?.nostrEvents.bytes,
                          index: index,
                          count: count,
                        ),
                        (index, count) => StorageUsageTile(
                          icon: Icons.attach_file,
                          title: l.storageBlobs,
                          subtitle: l.storageBlobsSubtitle,
                          bytes: usage?.blobBytes,
                          index: index,
                          count: count,
                        ),
                      ],
                    ),
                    SettingsSectionHeader(
                      title: l.storageCleanUp,
                      description: l.storageCleanUpDescription,
                    ),
                    SettingsGroup(
                      rows: [
                        (index, count) => SettingsActionTile(
                          icon: Icons.cleaning_services_outlined,
                          title: l.storageFreeSpace,
                          subtitle: switch (freeable) {
                            null => null,
                            0 => l.storageNothingToFree,
                            _ => l.storageFreeSpaceSubtitle(
                              formatFileSize(freeable, l),
                            ),
                          },
                          isBusy: controller.isFreeing,
                          index: index,
                          count: count,
                          onTap:
                              controller.isFreeing ||
                                  freeable == null ||
                                  freeable == 0
                              ? null
                              : () => controller.freeSpace(context),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
