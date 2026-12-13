import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:nmail_core/app/routes/app_routes.dart';
import 'package:nmail_core/controllers/storage_controller.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/utils/extra_accent.dart';
import 'package:nmail_core/utils/get_attachements.dart';
import 'package:nmail_core/utils/responsive_helper.dart';
import 'package:nmail_core/widgets/controller_builder.dart';
import 'widgets/settings_action_tile.dart';
import 'widgets/settings_group.dart';
import 'widgets/settings_section_header.dart';
import 'widgets/storage_usage_summary.dart';
import 'widgets/storage_usage_tile.dart';
import 'package:nmail_core/views/shared/signer_requests_button.dart';

class StorageSettingsView extends StatelessWidget {
  const StorageSettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final mailColor = colors.primary;
    final nostrEventsColor = colors.secondary;
    final largeEmailsColor = colors.tertiary;
    final attachmentsColor = extraAccent(colors);

    return ControllerBuilder(
      create: StorageController.new,
      builder: (context, controller) {
        final usage = controller.usage;
        final freeable = usage?.freeableBytes;
        final sizes = usage == null
            ? null
            : formatFileSizes([
                usage.mail.bytes,
                usage.nostrEvents.bytes,
                usage.largeEmailBytes,
                usage.attachmentBytes,
              ], l);

        return Scaffold(
          appBar: AppBar(
            title: Text(l.settingsStorage),
            actionsPadding: .only(right: 8),
            actions: const [SignerRequestsButton()],
          ),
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
                    SettingsSectionHeader(title: l.storageOnDevice),
                    StorageUsageSummary(
                      total: sizes?.total,
                      segments: [
                        (bytes: usage?.mail.bytes ?? 0, color: mailColor),
                        (
                          bytes: usage?.nostrEvents.bytes ?? 0,
                          color: nostrEventsColor,
                        ),
                        (
                          bytes: usage?.largeEmailBytes ?? 0,
                          color: largeEmailsColor,
                        ),
                        (
                          bytes: usage?.attachmentBytes ?? 0,
                          color: attachmentsColor,
                        ),
                      ],
                    ),
                    SettingsGroup(
                      rows: [
                        (index, count) => StorageUsageTile(
                          icon: Icons.mail_outline,
                          color: mailColor,
                          title: l.storageMail,
                          subtitle: l.storageMailSubtitle,
                          size: sizes?.parts[0],
                          index: index,
                          count: count,
                        ),
                        (index, count) => StorageUsageTile(
                          icon: Icons.data_object_outlined,
                          color: nostrEventsColor,
                          title: l.storageNostrEvents,
                          subtitle: l.storageNostrEventsSubtitle,
                          size: sizes?.parts[1],
                          index: index,
                          count: count,
                        ),
                        (index, count) => StorageUsageTile(
                          icon: Icons.mail_lock_outlined,
                          color: largeEmailsColor,
                          title: l.storageLargeEmails,
                          subtitle: l.storageLargeEmailsSubtitle,
                          size: sizes?.parts[2],
                          index: index,
                          count: count,
                          onTap: () => context.push(AppRoutes.settingsMessages),
                        ),
                        (index, count) => StorageUsageTile(
                          icon: Icons.attach_file,
                          color: attachmentsColor,
                          title: l.storageAttachments,
                          subtitle: l.storageAttachmentsSubtitle,
                          size: sizes?.parts[3],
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
