import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:introduction_screen/introduction_screen.dart';

import '../../app/routes/app_routes.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/services/storage_service.dart';
import 'package:nmail_core/utils/responsive_helper.dart';
import '../settings/widgets/language_button.dart';
import 'widgets/gift_wrap_illustration.dart';
import 'widgets/onboarding_nostr_apps.dart';
import 'widgets/provider_switch_illustration.dart';
import 'widgets/relay_network_illustration.dart';
import 'widgets/roadmap_illustration.dart';

class OnboardingView extends StatelessWidget {
  const OnboardingView({super.key});

  Future<void> _onDone(BuildContext context) async {
    final storage = GetIt.I<StorageService>();
    await storage.saveSetting('has_seen_onboarding', true);
    if (context.mounted) context.go(AppRoutes.login);
  }

  PageDecoration _getPageDecoration(BuildContext context) {
    return PageDecoration(
      titleTextStyle: TextStyle(
        fontSize: 28.0,
        fontWeight: FontWeight.w700,
        color: Theme.of(context).colorScheme.primary,
      ),
      bodyTextStyle: TextStyle(
        fontSize: 18.0,
        color: Theme.of(context).colorScheme.onSurface,
      ),
      bodyPadding: const EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 16.0),
      pageColor: Theme.of(context).colorScheme.surface,
      imagePadding: EdgeInsets.zero,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const Align(
              alignment: AlignmentDirectional.centerEnd,
              child: Padding(
                padding: EdgeInsets.all(8),
                child: LanguageButton(),
              ),
            ),
            Expanded(
              child: ResponsiveCenter(
                maxWidth: 600,
                child: IntroductionScreen(
                  pages: [
                    PageViewModel(
                      title: l.onboardingPage1Title,
                      body: l.onboardingPage1Body,
                      image: Image.asset(
                        'icons/original_transparent_3x.png',
                        width: 160,
                        height: 160,
                      ),
                      decoration: _getPageDecoration(context),
                    ),
                    PageViewModel(
                      title: l.onboardingPage2Title,
                      body: l.onboardingPage2Body,
                      image: const RelayNetworkIllustration(),
                      decoration: _getPageDecoration(context),
                    ),
                    PageViewModel(
                      title: l.onboardingPage3Title,
                      body: l.onboardingPage3Body,
                      image: const ProviderSwitchIllustration(),
                      decoration: _getPageDecoration(context),
                    ),
                    PageViewModel(
                      title: l.onboardingPage4Title,
                      body: l.onboardingPage4Body,
                      image: const OnboardingNostrApps(),
                      decoration: _getPageDecoration(context),
                    ),
                    PageViewModel(
                      title: l.onboardingPage5Title,
                      body: l.onboardingPage5Body,
                      image: const GiftWrapIllustration(),
                      decoration: _getPageDecoration(context),
                    ),
                    PageViewModel(
                      title: l.onboardingPage6Title,
                      body: l.onboardingPage6Body,
                      image: const RoadmapIllustration(),
                      decoration: _getPageDecoration(context),
                    ),
                  ],
                  // introduction_screen builds on material_ui, whose Theme is not the
                  // app's: its scaffold and buttons would fall back to default colors.
                  globalBackgroundColor: colorScheme.surface,
                  onDone: () => _onDone(context),
                  onSkip: () => _onDone(context),
                  showSkipButton: true,
                  overrideSkip: (_, onPressed) => TextButton(
                    onPressed: onPressed,
                    child: Text(
                      l.onboardingSkip,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                  overrideNext: (_, onPressed) => Semantics(
                    label: l.onboardingNext,
                    button: true,
                    child: TextButton(
                      onPressed: onPressed,
                      child: const Icon(Icons.arrow_forward),
                    ),
                  ),
                  overrideDone: (_, onPressed) => TextButton(
                    onPressed: onPressed,
                    child: Text(
                      l.onboardingDone,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                  dotsDecorator: DotsDecorator(
                    activeSize: const Size(22.0, 10.0),
                    activeColor: colorScheme.primary,
                    color: colorScheme.onSurface.withValues(alpha: 0.3),
                    activeShape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(25.0)),
                    ),
                    spacing: const EdgeInsets.symmetric(horizontal: 4.0),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
