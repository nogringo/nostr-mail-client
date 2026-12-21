import 'package:flutter/material.dart';

import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/models/scheduler_dvm.dart';
import 'package:nmail_core/utils/nostr_utils.dart';
import 'package:nmail_core/utils/relay_utils.dart';
import 'package:nmail_core/utils/segmented_list_shape.dart';

class SchedulerDvmTile extends StatelessWidget {
  const SchedulerDvmTile({
    super.key,
    required this.dvm,
    required this.index,
    required this.count,
    required this.isRemovable,
    required this.onRemove,
  });

  final SchedulerDvm dvm;
  final int index;
  final int count;

  final bool isRemovable;

  /// Null while the button is disabled.
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final subtitle = dvm.isDefault
        ? l.settingsSchedulerDvmDefault
        : dvm.relays.map(formatRelayUrl).join(', ');

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: segmentedListGap / 2,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: ListTile(
          tileColor: colorScheme.surfaceContainerHigh,
          shape: segmentedListShape(index: index, count: count),
          minTileHeight: subtitle.isEmpty ? 56 : 72,
          leading: const Icon(Icons.schedule_send_outlined),
          title: Text(shortNpub(dvm.pubkey)),
          subtitle: subtitle.isEmpty
              ? null
              : Text(subtitle, maxLines: 2, overflow: TextOverflow.ellipsis),
          trailing: isRemovable
              ? IconButton(
                  icon: const Icon(Icons.close),
                  tooltip: l.actionRemove,
                  onPressed: onRemove,
                )
              : null,
        ),
      ),
    );
  }
}
