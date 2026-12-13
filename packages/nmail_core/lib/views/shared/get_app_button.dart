import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'layout_constants.dart';
import '../get_app/show_get_app.dart';

/// Tells web users that native apps exist and where to download them.
class GetAppButton extends StatelessWidget {
  const GetAppButton.rail({super.key}) : _inRail = true;

  const GetAppButton.drawer({super.key}) : _inRail = false;

  final bool _inRail;

  @override
  Widget build(BuildContext context) {
    // No App Store link to send iOS users to yet.
    if (!kIsWeb || defaultTargetPlatform == TargetPlatform.iOS) {
      return const SizedBox.shrink();
    }

    final l = AppLocalizations.of(context);
    final icon = Icon(
      defaultTargetPlatform == TargetPlatform.android
          ? Icons.install_mobile_outlined
          : Icons.install_desktop_outlined,
    );

    if (_inRail) {
      return IconButton(
        icon: icon,
        tooltip: l.getTheApp,
        onPressed: () => showGetApp(context),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: LayoutConstants.navigationInset,
      ),
      child: ListTile(
        leading: icon,
        title: Text(l.getTheApp),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        onTap: () => showGetApp(context),
      ),
    );
  }
}
