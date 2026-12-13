import 'package:flutter/material.dart';

import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/utils/language_tags.dart';

/// Lets the user pick a language by name or type any BCP 47 tag. Returns the
/// tag, or null when dismissed.
Future<String?> showAddLanguageDialog(
  BuildContext context, {
  required bool Function(String tag) isAlreadyAdded,
}) => showDialog<String>(
  context: context,
  builder: (_) => AddLanguageDialog(isAlreadyAdded: isAlreadyAdded),
);

class AddLanguageDialog extends StatefulWidget {
  const AddLanguageDialog({super.key, required this.isAlreadyAdded});

  final bool Function(String tag) isAlreadyAdded;

  @override
  State<AddLanguageDialog> createState() => _AddLanguageDialogState();
}

class _AddLanguageDialogState extends State<AddLanguageDialog> {
  String _query = '';

  List<String> get _matches {
    final query = _query.trim().toLowerCase();
    final matches = [
      for (final tag in pickableLanguages)
        if (!widget.isAlreadyAdded(tag) &&
            (tag.startsWith(query) ||
                languageTagName(tag)!.toLowerCase().contains(query) ||
                englishLanguageName(tag)!.toLowerCase().contains(query)))
          tag,
    ];

    final typed = normalizeLanguageTag(query);
    if (typed != null &&
        !pickableLanguages.contains(typed) &&
        !widget.isAlreadyAdded(typed)) {
      matches.add(typed);
    }
    return matches;
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final matches = _matches;

    return AlertDialog(
      title: Text(l.profileLanguageAddTitle),
      contentPadding: const EdgeInsets.only(top: 16),
      content: SizedBox(
        width: 360,
        height: 360,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: TextField(
                autofocus: true,
                decoration: InputDecoration(
                  hintText: l.profileLanguageSearchHint,
                  prefixIcon: const Icon(Icons.search),
                ),
                onChanged: (value) => setState(() => _query = value),
                onSubmitted: (_) {
                  final matches = _matches;
                  if (matches.length == 1) Navigator.pop(context, matches[0]);
                },
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: matches.isEmpty
                  ? Center(
                      child: Text(
                        l.profileLanguageNoMatch,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    )
                  : ListView.builder(
                      itemCount: matches.length,
                      itemBuilder: (context, index) {
                        final tag = matches[index];
                        final name = languageTagName(tag);
                        return ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 24,
                          ),
                          title: Text(name ?? tag),
                          subtitle: name == null ? null : Text(tag),
                          onTap: () => Navigator.pop(context, tag),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l.actionCancel),
        ),
      ],
    );
  }
}
