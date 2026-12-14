import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:nmail_core/l10n/generated/app_localizations.dart';

class EmailSourceCopyButton extends StatelessWidget {
  EmailSourceCopyButton({super.key, required this.source});

  /// Null while it loads or when it cannot be loaded.
  final String? source;

  final _copied = ValueNotifier(false);

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final source = this.source;

    return ValueListenableBuilder(
      valueListenable: _copied,
      builder: (context, copied, _) => IconButton(
        icon: Icon(copied ? Icons.check : Icons.copy),
        tooltip: l.actionCopy,
        onPressed: source == null ? null : () => _copy(source),
      ),
    );
  }

  void _copy(String source) {
    Clipboard.setData(ClipboardData(text: source));
    _copied.value = true;
    Future.delayed(const Duration(seconds: 2), () => _copied.value = false);
  }
}
