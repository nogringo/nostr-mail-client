import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import 'package:nmail_core/app/config/app_config.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/models/showcased_nostr_app.dart';
import 'package:nmail_core/services/app_update_service.dart';
import '../get_app_device.dart';
import 'devices_illustration.dart';

class GetAppContent extends StatefulWidget {
  const GetAppContent({super.key});

  @override
  State<GetAppContent> createState() => _GetAppContentState();
}

class _GetAppContentState extends State<GetAppContent> {
  var _device = GetAppDevice.current;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return ValueListenableBuilder(
      valueListenable: GetIt.I<AppUpdateService>().latestRelease,
      builder: (context, release, _) {
        final (:main, :alternative) = _device.downloads(release, l);
        final allDownloads = GetAppDownload(
          l.getAppAllDownloads,
          release?.url ?? AppConfig.latestReleaseUrl,
        );

        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DevicesIllustration(selected: _device),
            const SizedBox(height: 20),
            Text(
              l.getAppTitle,
              textAlign: TextAlign.center,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: colorScheme.primary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              l.getAppBody,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 28),
            SegmentedButton<GetAppDevice>(
              segments: [
                for (final device in GetAppDevice.values)
                  ButtonSegment(value: device, label: Text(device.label)),
              ],
              selected: {_device},
              onSelectionChanged: (devices) =>
                  setState(() => _device = devices.single),
              showSelectedIcon: false,
              expandedInsets: EdgeInsets.zero,
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(52),
              ),
              icon: _device == GetAppDevice.android
                  ? const _ZapstoreLogo()
                  : const Icon(Icons.download_rounded),
              label: Text(main.label),
              onPressed: () => main.open(context),
            ),
            AnimatedSize(
              duration: MediaQuery.disableAnimationsOf(context)
                  ? Duration.zero
                  : Durations.medium2,
              curve: Curves.easeInOut,
              alignment: Alignment.topCenter,
              child: alternative == null
                  ? const SizedBox(width: double.infinity, height: 16)
                  : Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Center(
                        child: TextButton(
                          onPressed: () => alternative.open(context),
                          child: Text(alternative.label),
                        ),
                      ),
                    ),
            ),
            Center(
              child: TextButton.icon(
                style: TextButton.styleFrom(
                  foregroundColor: colorScheme.onSurfaceVariant,
                ),
                icon: const Icon(Icons.open_in_new_rounded, size: 16),
                label: Text(allDownloads.label),
                onPressed: () => allDownloads.open(context),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _ZapstoreLogo extends StatelessWidget {
  const _ZapstoreLogo();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(5),
      child: Image.asset(
        'assets/nostr_apps/zapstore.webp',
        package: ShowcasedNostrApp.packageName,
        width: 20,
        height: 20,
        excludeFromSemantics: true,
      ),
    );
  }
}
