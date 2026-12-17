import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:nmail_core/app/routes/app_routes.dart';
import 'package:nmail_core/controllers/community_theme_report_controller.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/models/community_theme.dart';
import 'package:nmail_core/utils/toast_helper.dart';
import 'package:nmail_core/widgets/controller_builder.dart';

class CommunityThemeReportDialog extends StatelessWidget {
  const CommunityThemeReportDialog({super.key, required this.theme});

  final CommunityTheme theme;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    const gutter = EdgeInsets.symmetric(horizontal: 24);

    return ControllerBuilder(
      create: () => CommunityThemeReportController(theme: theme),
      builder: (context, controller) => AlertDialog(
        scrollable: true,
        title: Text(l.communityThemeReportTitle),
        // The radio tiles run edge to edge, so the gutter is per child.
        contentPadding: const EdgeInsets.only(top: 16, bottom: 24),
        content: SizedBox(
          width: 400,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              RadioGroup<ThemeReportReason>(
                groupValue: controller.reason,
                onChanged: (reason) => controller.reason = reason,
                child: Column(
                  children: [
                    for (final reason in ThemeReportReason.values)
                      RadioListTile<ThemeReportReason>(
                        contentPadding: gutter,
                        value: reason,
                        enabled: !controller.isReporting,
                        title: Text(_label(l, reason)),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              CheckboxListTile(
                contentPadding: gutter,
                value: controller.reportsAuthor,
                enabled: !controller.isReporting,
                onChanged: (value) => controller.reportsAuthor = value!,
                title: Text(l.communityThemeReportAuthor),
                subtitle: Text(l.communityThemeReportAuthorHint),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: gutter,
                child: Text(
                  l.communityThemeReportPublic,
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l.actionCancel),
          ),
          FilledButton(
            onPressed: controller.reason == null || controller.isReporting
                ? null
                : () => _report(context, controller),
            child: controller.isReporting
                ? const SizedBox.square(
                    dimension: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(l.communityThemeReportAction),
          ),
        ],
      ),
    );
  }

  String _label(AppLocalizations l, ThemeReportReason reason) =>
      switch (reason) {
        ThemeReportReason.nudity => l.communityThemeReportNudity,
        ThemeReportReason.profanity => l.communityThemeReportProfanity,
        ThemeReportReason.illegal => l.communityThemeReportIllegal,
        ThemeReportReason.spam => l.communityThemeReportSpam,
        ThemeReportReason.other => l.communityThemeReportOther,
      };

  Future<void> _report(
    BuildContext context,
    CommunityThemeReportController controller,
  ) async {
    final l = AppLocalizations.of(context);
    final router = GoRouter.of(context);
    try {
      await controller.report();
    } catch (_) {
      if (context.mounted) {
        ToastHelper.error(context, l.communityThemeReportError);
      }
      return;
    }
    if (!context.mounted) return;
    Navigator.of(context).pop();
    router.go(AppRoutes.settingsAppearanceThemes);
  }
}
