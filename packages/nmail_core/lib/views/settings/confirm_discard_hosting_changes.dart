import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import '../../controllers/blossom_servers_controller.dart';
import '../../controllers/bridges_controller.dart';
import '../../controllers/dm_relays_controller.dart';
import '../../controllers/nip65_relays_controller.dart';
import '../../controllers/private_relays_controller.dart';
import 'widgets/discard_changes_dialog.dart';

/// Asks before leaving the hosting page with staged edits, and throws them away
/// once confirmed. Returns whether the page may be left.
///
/// Wired as the route's `onExit` rather than a [PopScope] so it also covers the
/// browser back button, which changes the URL instead of popping the navigator.
Future<bool> confirmDiscardHostingChanges(BuildContext context) async {
  if (!GetIt.I.isRegistered<Nip65RelaysController>()) return true;

  final nip65Relays = GetIt.I<Nip65RelaysController>();
  final dmRelays = GetIt.I<DmRelaysController>();
  final privateRelays = GetIt.I<PrivateRelaysController>();
  final blossomServers = GetIt.I<BlossomServersController>();
  final blossomInboxServers = GetIt.I<BlossomInboxServersController>();
  final bridges = GetIt.I<BridgesController>();

  final discards = <VoidCallback>[
    if (nip65Relays.hasChanges) nip65Relays.discardChanges,
    if (dmRelays.hasChanges) dmRelays.discardChanges,
    if (privateRelays.hasChanges) privateRelays.discardChanges,
    if (blossomServers.hasChanges) blossomServers.discardChanges,
    if (blossomInboxServers.hasChanges) blossomInboxServers.discardChanges,
    if (bridges.hasChanges) bridges.discardChanges,
  ];
  if (discards.isEmpty) return true;

  final shouldDiscard = await showDialog<bool>(
    context: context,
    builder: (_) => const DiscardChangesDialog(),
  );
  if (shouldDiscard != true) return false;

  for (final discard in discards) {
    discard();
  }
  return true;
}
