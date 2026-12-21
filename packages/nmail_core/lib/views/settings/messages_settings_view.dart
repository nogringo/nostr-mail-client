import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import 'package:nmail_core/controllers/settings_controller.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/services/screen_security.dart';
import 'package:nmail_core/utils/responsive_helper.dart';
import 'widgets/always_load_images_tile.dart';
import 'widgets/doh_server_tile.dart';
import 'widgets/download_limit_tile.dart';
import 'widgets/prefer_nostr_tile.dart';
import 'widgets/scheduler_dvms_section.dart';
import 'widgets/screen_security_tile.dart';
import 'widgets/settings_group.dart';
import 'widgets/settings_section_header.dart';
import 'widgets/signatures_nav_tile.dart';
import 'package:nmail_core/views/shared/signer_requests_button.dart';

class MessagesSettingsView extends StatelessWidget {
  const MessagesSettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final settings = GetIt.I<SettingsController>();

    return Scaffold(
      appBar: AppBar(
        title: Text(l.settingsMessages),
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
                const SizedBox(height: 8),
                SettingsGroup(
                  rows: [
                    (index, count) =>
                        SignaturesNavTile(index: index, count: count),
                    (index, count) =>
                        AlwaysLoadImagesTile(index: index, count: count),
                    (index, count) =>
                        PreferNostrTile(index: index, count: count),
                    if (ScreenSecurity.isSupported)
                      (index, count) =>
                          ScreenSecurityTile(index: index, count: count),
                  ],
                ),
                SettingsSectionHeader(
                  title: l.settingsAutoDownload,
                  description: l.settingsAutoDownloadDescription,
                ),
                SettingsGroup(
                  rows: [
                    (index, count) => DownloadLimitTile(
                      icon: Icons.inbox_outlined,
                      title: l.settingsAutoDownloadAccepted,
                      limit: settings.downloadLimitAllowed,
                      onSelected: settings.setDownloadLimitAllowed,
                      index: index,
                      count: count,
                    ),
                    (index, count) => DownloadLimitTile(
                      icon: Icons.how_to_reg_outlined,
                      title: l.settingsAutoDownloadOthers,
                      limit: settings.downloadLimitUnknown,
                      onSelected: settings.setDownloadLimitUnknown,
                      index: index,
                      count: count,
                    ),
                  ],
                ),
                const SchedulerDvmsSection(),
                SettingsSectionHeader(
                  title: l.settingsDohServer,
                  description: l.settingsDohServerDescription,
                ),
                SettingsGroup(
                  rows: [
                    (index, count) => DohServerTile(index: index, count: count),
                  ],
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
