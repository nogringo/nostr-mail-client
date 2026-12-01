import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:ndk/entities.dart';

import 'package:nmail_core/config/nostr_config.dart';
import '../../../controllers/nip65_relays_controller.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/utils/relay_utils.dart';
import 'hosting_add_tile.dart';
import 'hosting_empty_tile.dart';
import 'hosting_loading_tile.dart';
import 'hosting_resource_tile.dart';
import 'recommendation_chips.dart';
import 'relay_direction_tile.dart';
import 'reorderable_settings_group.dart';
import 'settings_group.dart';
import 'settings_section_header.dart';

class Nip65RelaysSection extends StatelessWidget {
  const Nip65RelaysSection({super.key});

  Future<void> _addRelay(
    BuildContext context,
    Nip65RelaysController nip65RelaysController,
  ) async {
    final l = AppLocalizations.of(context);
    final inputController = TextEditingController();
    String? errorText;
    String? preview;
    ReadWriteMarker marker = ReadWriteMarker.readWrite;

    final result = await showDialog<MapEntry<String, ReadWriteMarker>>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          backgroundColor: Theme.of(context).colorScheme.surfaceContainerLow,
          title: Text(l.relayAddTitle),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: inputController,
                decoration: InputDecoration(
                  hintText: l.relayUrlHint,
                  labelText: l.relayUrlLabel,
                  errorText: errorText,
                ),
                autofocus: true,
                inputFormatters: [
                  FilteringTextInputFormatter.deny(
                    RegExp(r'\s'),
                    replacementString: '',
                  ),
                ],
                onChanged: (value) {
                  setDialogState(() {
                    errorText = null;
                    final normalized = normalizeRelayUrl(value.trim());
                    preview = (normalized != value.trim()) ? normalized : null;
                  });
                },
                onSubmitted: (value) {
                  final url = normalizeRelayUrl(value.trim());
                  if (!isValidRelayUrl(url)) {
                    setDialogState(() => errorText = l.relayInvalidUrl);
                    return;
                  }
                  Navigator.pop(context, MapEntry(url, marker));
                },
              ),
              if (preview != null)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    l.hostingWillBeAddedAs(preview!),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              const SizedBox(height: 16),
              Text(
                l.relayDirection,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 8),
              SettingsGroup(
                rows: [
                  for (final option in ReadWriteMarker.values)
                    (index, count) => RelayDirectionTile(
                      marker: option,
                      isSelected: option == marker,
                      onSelected: () => setDialogState(() => marker = option),
                      index: index,
                      count: count,
                    ),
                ],
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l.actionCancel),
            ),
            TextButton(
              onPressed: () async {
                final url = normalizeRelayUrl(inputController.text.trim());
                if (!isValidRelayUrl(url)) {
                  setDialogState(() => errorText = l.relayInvalidUrl);
                  return;
                }

    if (needsPlainTransportWarning(url)) {
      // TODO(l10n): localize alongside the other relay strings.
      final proceed = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: const Text('Unencrypted relay'),
          content: Text(
            '$url uses plain ws:// over the public internet. Everything you '
            'send or fetch through it travels unencrypted. Add it anyway?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(l.actionCancel),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(l.actionAdd),
            ),
          ],
        ),
      );
      if (proceed != true) return;
      if (!context.mounted) return; // use_build_context_synchronously
    }
                Navigator.pop(context, MapEntry(url, marker));
              },
              child: Text(l.actionAdd),
            ),
          ],
        ),
      ),
    );

    if (result != null) {
      nip65RelaysController.addRelay(result.key, result.value);
    }
  }

  String _markerLabel(AppLocalizations l, ReadWriteMarker marker) {
    return switch (marker) {
      ReadWriteMarker.readWrite => l.relayMarkerReadWrite,
      ReadWriteMarker.readOnly => l.relayMarkerRead,
      ReadWriteMarker.writeOnly => l.relayMarkerWrite,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);

    final controller = GetIt.I<Nip65RelaysController>();

    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final relays = controller.relays ?? const <String, ReadWriteMarker>{};

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SettingsSectionHeader(
              title: l.relayInboxOutboxTitle,
              description: l.relayInboxOutboxDescription,
            ),
            if (controller.isLoading)
              const HostingLoadingTile()
            else ...[
              ReorderableSettingsGroup(
                itemCount: relays.length,
                onReorderItem: controller.reorder,
                itemBuilder: (index, count) {
                  final MapEntry(key: relay, value: marker) = relays.entries
                      .elementAt(index);
                  final canRemove = controller.canToggleDeletion(relay);
                  return HostingResourceTile(
                    key: ValueKey(relay),
                    label: formatRelayUrl(relay),
                    subtitle: _markerLabel(l, marker),
                    index: index,
                    count: count,
                    isMarkedForDeletion: controller.markedForDeletion.contains(
                      relay,
                    ),
                    removeTooltip: canRemove
                        ? l.relayRemoveTooltip
                        : l.relayKeepOneTooltip,
                    onToggleDeletion: canRemove
                        ? () => controller.toggleRelayDeletion(relay)
                        : null,
                    onTap: () => controller.cycleMarker(relay),
                  );
                },
                footer: [
                  if (relays.isEmpty)
                    (index, count) => HostingEmptyTile(
                      icon: Icons.warning_amber_rounded,
                      message: l.relayInboxOutboxEmpty,
                      index: index,
                      count: count,
                    ),
                  (index, count) => HostingAddTile(
                    label: l.relayAdd,
                    index: index,
                    count: count,
                    onTap: () => _addRelay(context, controller),
                  ),
                ],
              ),
              RecommendationChips(
                recommendations: NostrConfig.recommendedInboxOutboxRelays,
                isAlreadyAdded: relays.containsKey,
                onAdd: controller.addRecommendedRelay,
                formatLabel: formatRelayUrl,
              ),
            ],
          ],
        );
      },
    );
  }
}
