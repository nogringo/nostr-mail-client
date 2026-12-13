import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import '../../app/routes/app_router.dart';
import '../../controllers/auth_controller.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/utils/responsive_helper.dart';
import '../settings/widgets/language_button.dart';
import 'widgets/auth_header.dart';
import 'widgets/login_form.dart';
import 'widgets/registration_form.dart';
import 'widgets/sync_code_explanation_view.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key, this.isAddingAccount = false});

  AuthController get controller => GetIt.I<AuthController>();

  /// Reached from `/accounts/add` while already logged in, where the user
  /// needs a way back to the inbox.
  final bool isAddingAccount;

  @override
  Widget build(BuildContext context) {
    final scaffold = Scaffold(
      appBar: isAddingAccount
          ? AppBar(
              title: ValueListenableBuilder(
                valueListenable: controller.showSyncCodeExplanation,
                builder: (context, showSyncCodeExplanation, _) {
                  final l = AppLocalizations.of(context);
                  return Text(
                    showSyncCodeExplanation
                        ? l.authYourSyncCode
                        : l.inboxAddAccount,
                  );
                },
              ),
              // AppBar only centers a leading that is itself an IconButton,
              // so a wrapped one needs its own Center or it fills the 56px slot.
              leading: ValueListenableBuilder(
                valueListenable: controller.showSyncCodeExplanation,
                // No shortcut past the sync code backup of a fresh account.
                builder: (context, showSyncCodeExplanation, _) =>
                    showSyncCodeExplanation
                    ? const SizedBox.shrink()
                    : Center(
                        child: BackButton(onPressed: AppRouter.popOrGoInbox),
                      ),
              ),
            )
          : null,
      body: SafeArea(
        child: Column(
          children: [
            if (!isAddingAccount)
              const Align(
                alignment: AlignmentDirectional.centerEnd,
                child: Padding(
                  padding: EdgeInsets.all(8),
                  child: LanguageButton(),
                ),
              ),
            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  child: ResponsiveCenter(
                    maxWidth: 400,
                    padding: const EdgeInsets.all(24),
                    child: ListenableBuilder(
                      listenable: Listenable.merge([
                        controller.showSyncCodeExplanation,
                        controller.isRegistering,
                      ]),
                      builder: (context, _) {
                        final l = AppLocalizations.of(context);
                        final showSyncCode =
                            controller.showSyncCodeExplanation.value;
                        final isRegistering = controller.isRegistering.value;
                        return Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            if (!isAddingAccount) ...[
                              AuthHeader(
                                title: showSyncCode
                                    ? l.authYourSyncCode
                                    : isRegistering
                                    ? l.authCreateAccount
                                    : l.authHeaderTitle,
                              ),
                              const SizedBox(height: 48),
                            ],
                            AnimatedSize(
                              duration: const Duration(milliseconds: 300),
                              alignment: Alignment.topCenter,
                              child: AnimatedSwitcher(
                                duration: const Duration(milliseconds: 300),
                                layoutBuilder: (current, previous) => Stack(
                                  alignment: Alignment.topCenter,
                                  children: [...previous, ?current],
                                ),
                                child: showSyncCode
                                    ? SyncCodeExplanationView()
                                    : isRegistering
                                    ? const RegistrationForm()
                                    : const LoginForm(),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );

    if (!isAddingAccount) return scaffold;

    // Entered with `go`, so there is nothing to pop: without this the OS
    // back button would leave the app instead of returning to the inbox.
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        AppRouter.popOrGoInbox();
      },
      child: scaffold,
    );
  }
}
