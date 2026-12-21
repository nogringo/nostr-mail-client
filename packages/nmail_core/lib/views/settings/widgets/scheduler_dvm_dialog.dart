import 'package:flutter/material.dart';

import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/models/scheduler_dvm.dart';

/// Pops the [SchedulerDvm] read from [controller].
class SchedulerDvmDialog extends StatelessWidget {
  const SchedulerDvmDialog({super.key, required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);

    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller,
      builder: (context, value, _) {
        final dvm = SchedulerDvm.tryParse(value.text);
        final isInvalid = dvm == null && value.text.trim().isNotEmpty;

        return AlertDialog(
          title: Text(l.settingsSchedulerDvmAdd),
          content: SizedBox(
            width: 400,
            child: TextField(
              controller: controller,
              autofocus: true,
              autocorrect: false,
              enableSuggestions: false,
              decoration: InputDecoration(
                hintText: 'npub1...',
                helperText: l.settingsSchedulerDvmHelper,
                helperMaxLines: 3,
                errorText: isInvalid ? l.settingsSchedulerDvmInvalid : null,
              ),
              onSubmitted: dvm == null
                  ? null
                  : (_) => Navigator.pop(context, dvm),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l.actionCancel),
            ),
            TextButton(
              onPressed: dvm == null ? null : () => Navigator.pop(context, dvm),
              child: Text(l.actionAdd),
            ),
          ],
        );
      },
    );
  }
}
