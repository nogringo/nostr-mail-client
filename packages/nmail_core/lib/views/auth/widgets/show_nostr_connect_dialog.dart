import 'package:flutter/material.dart';
import 'package:ndk/ndk.dart';

import 'package:nmail_core/controllers/nostr_connect_controller.dart';
import 'nostr_connect_dialog.dart';

/// Shows a Nostr Connect QR code until a signer pairs. Returns that signer, or
/// null when dismissed.
Future<EventSigner?> showNostrConnectDialog(BuildContext context) async {
  ModalRoute<Object?>? route;
  final controller = NostrConnectController(
    onPaired: (signer) {
      final shown = route;
      if (shown != null && shown.isCurrent) shown.navigator?.pop(signer);
    },
  );
  try {
    return await showDialog<EventSigner>(
      context: context,
      builder: (dialogContext) {
        route = ModalRoute.of(dialogContext);
        return NostrConnectDialog(controller: controller);
      },
    );
  } finally {
    // The dialog keeps building through its exit animation.
    final shown = route;
    if (shown == null) {
      controller.dispose();
    } else {
      shown.completed.then((_) => controller.dispose());
    }
  }
}
