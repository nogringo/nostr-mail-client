import 'package:flutter/material.dart';

import '../../../controllers/profile_controller.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/utils/language_tags.dart';
import '../../settings/widgets/hosting_add_tile.dart';
import '../../settings/widgets/hosting_empty_tile.dart';
import '../../settings/widgets/hosting_resource_tile.dart';
import '../../settings/widgets/recommendation_chips.dart';
import '../../settings/widgets/reorderable_settings_group.dart';
import '../../settings/widgets/settings_section_header.dart';
import 'add_language_dialog.dart';

/// NIP-24 `languages` of the profile, dragged into order of preference.
class ProfileLanguagesSection extends StatelessWidget {
  const ProfileLanguagesSection({super.key, required this.controller});

  final ProfileController controller;

  Future<void> _addLanguage(BuildContext context) async {
    final tag = await showAddLanguageDialog(
      context,
      isAlreadyAdded: controller.hasLanguage,
    );
    if (tag != null) controller.addLanguage(tag);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final languages = controller.languages;
    final deviceLanguages = {
      for (final locale in [
        Localizations.localeOf(context),
        ...WidgetsBinding.instance.platformDispatcher.locales,
      ])
        ?normalizeLanguageTag(
          Locale.fromSubtags(
            languageCode: locale.languageCode,
            scriptCode: locale.scriptCode,
          ).toLanguageTag(),
        ),
    }.toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SettingsSectionHeader(
          title: l.profileLanguagesTitle,
          description: l.profileLanguagesDescription,
        ),
        ReorderableSettingsGroup(
          itemCount: languages.length,
          onReorderItem: controller.reorderLanguage,
          itemBuilder: (index, count) {
            final tag = languages[index];
            final name = languageTagName(tag);
            return HostingResourceTile(
              key: ValueKey(tag),
              label: name ?? tag,
              subtitle: name == null ? null : tag,
              index: index,
              count: count,
              isMarkedForDeletion: false,
              removeTooltip: l.profileLanguageRemoveTooltip,
              onToggleDeletion: () => controller.removeLanguage(tag),
            );
          },
          footer: [
            if (languages.isEmpty)
              (index, count) => HostingEmptyTile(
                icon: Icons.translate,
                message: l.profileLanguagesEmpty,
                index: index,
                count: count,
              ),
            (index, count) => HostingAddTile(
              label: l.profileLanguageAdd,
              index: index,
              count: count,
              onTap: () => _addLanguage(context),
            ),
          ],
        ),
        RecommendationChips(
          title: l.profileLanguagesSuggested,
          recommendations: deviceLanguages,
          isAlreadyAdded: controller.hasLanguage,
          onAdd: controller.addLanguage,
          formatLabel: (tag) => languageTagName(tag) ?? tag,
        ),
      ],
    );
  }
}
