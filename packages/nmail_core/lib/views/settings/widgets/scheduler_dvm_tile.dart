import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/models/scheduler_dvm.dart';
import 'package:nmail_core/services/metadata_service.dart';
import 'package:nmail_core/utils/metadata_extensions.dart';
import 'package:nmail_core/utils/nostr_utils.dart';
import 'package:nmail_core/utils/relay_utils.dart';
import 'package:nmail_core/utils/segmented_list_shape.dart';
import 'package:nmail_core/widgets/nostr_avatar_visual.dart';

class SchedulerDvmTile extends StatelessWidget {
  const SchedulerDvmTile({
    super.key,
    required this.dvm,
    required this.index,
    required this.count,
    required this.isSilent,
    required this.isRemovable,
    required this.onRemove,
  });

  final SchedulerDvm dvm;
  final int index;
  final int count;

  final bool isSilent;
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
      child: ValueListenableBuilder(
        valueListenable: GetIt.I<MetadataService>().of(
          dvm.pubkey,
          hintRelays: dvm.relays,
        ),
        builder: (context, metadata, _) => Material(
          type: MaterialType.transparency,
          child: ListTile(
            tileColor: colorScheme.surfaceContainerHigh,
            shape: segmentedListShape(index: index, count: count),
            minTileHeight: subtitle.isEmpty && !isSilent ? 56 : 72,
            leading: NostrAvatarVisual(
              pubkey: dvm.pubkey,
              metadata: metadata,
              radius: 12,
            ),
            title: Text(
              metadata?.realName ?? shortNpub(dvm.pubkey),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            subtitle: subtitle.isEmpty && !isSilent
                ? null
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (subtitle.isNotEmpty)
                        Text(
                          subtitle,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      if (isSilent)
                        Text(
                          l.settingsSchedulerDvmSilent,
                          style: TextStyle(color: colorScheme.error),
                        ),
                    ],
                  ),
            trailing: isRemovable
                ? IconButton(
                    icon: const Icon(Icons.close),
                    tooltip: l.actionRemove,
                    onPressed: onRemove,
                  )
                : null,
          ),
        ),
      ),
    );
  }
}
