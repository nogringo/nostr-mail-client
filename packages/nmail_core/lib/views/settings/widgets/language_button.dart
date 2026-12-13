import 'package:flutter/material.dart';

import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/utils/language_names.dart';
import 'show_language_picker.dart';

/// For the screens shown before login, where the settings page is out of reach.
class LanguageButton extends StatelessWidget {
  const LanguageButton({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);

    return Tooltip(
      message: l.settingsLanguage,
      child: TextButton.icon(
        onPressed: () => showLanguagePicker(context),
        icon: const Icon(Icons.translate),
        label: Text(languageName(Localizations.localeOf(context))),
      ),
    );
  }
}
