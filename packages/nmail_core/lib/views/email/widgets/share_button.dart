import 'package:flutter/material.dart';

import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/utils/share_origin.dart';

class ShareButton extends StatelessWidget {
  const ShareButton({super.key, required this.onShare});

  final void Function(Rect? origin) onShare;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(Icons.adaptive.share),
      onPressed: () => onShare(shareOriginOf(context)),
      tooltip: AppLocalizations.of(context).emailShare,
    );
  }
}
