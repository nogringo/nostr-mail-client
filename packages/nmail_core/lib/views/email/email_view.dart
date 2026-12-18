import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:nmail_core/views/email/email_controller.dart';

import '../../app/routes/app_routes.dart';
import '../../controllers/auth_controller.dart';
import '../../controllers/settings_controller.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/utils/responsive_helper.dart';
import '../inbox/widgets/reading_pane_builder.dart';
import 'widgets/delivery_banner.dart';
import 'widgets/desktop_actions_bar.dart';
import 'widgets/email_body_view.dart';
import 'widgets/email_navigation_buttons.dart';
import 'widgets/email_not_downloaded_view.dart';
import 'widgets/header_view.dart';
import 'widgets/mobile_actions_bar.dart';
import 'widgets/sender_verdict_banner.dart';
import 'package:nmail_core/views/shared/signer_requests_button.dart';

class EmailView extends StatelessWidget {
  const EmailView({super.key});

  /// Dynamic back navigation: pop if there's prior history (nested
  /// `/<folder>/email/<id>` route), otherwise go to the folder we know
  /// the email lives in. For share-link cold-start (`folder == null`),
  /// guess from sender pubkey (== me means sent).
  void _goBack(BuildContext context, EmailController controller) {
    if (context.canPop()) {
      context.pop();
      return;
    }
    final mailbox = controller.mailbox;
    if (mailbox != null) {
      context.go(AppRoutes.mailboxPath(mailbox));
      return;
    }
    final myPubkey = GetIt.I<AuthController>().publicKey;
    final isMine = controller.email?.senderPubkey == myPubkey;
    context.go(isMine ? AppRoutes.sent : AppRoutes.inbox);
  }

  @override
  Widget build(BuildContext context) {
    // EmailController is registered by the /:nostrId route builder with the
    // path-derived event id, so we just consume it here.
    final controller = EmailController.to;

    return ListenableBuilder(
      listenable: Listenable.merge([
        controller,
        GetIt.I<SettingsController>().readingPane,
      ]),
      builder: (context, _) {
        final l = AppLocalizations.of(context);
        final isWide = ResponsiveHelper.isNotMobile(context);
        final email = controller.email;
        final isMissing = !controller.isLoading && email == null;

        // The bars stay up while the next email loads.
        return Scaffold(
          appBar: AppBar(
            // Beside its list an email is closed, not left for the list.
            leading: ReadingPaneBuilder.isActive(context, controller.mailbox)
                ? CloseButton(onPressed: () => _goBack(context, controller))
                : BackButton(onPressed: () => _goBack(context, controller)),
            actions: const [SignerRequestsButton(), EmailNavigationButtons()],
            actionsPadding: .only(right: 8),
          ),
          bottomNavigationBar: isWide || isMissing
              ? null
              : const MobileActionsBar(),
          // A listed email loads from the local store within a few frames.
          body: controller.isLoading
              ? (controller.summary == null
                    ? const Center(child: CircularProgressIndicator())
                    : null)
              : email == null
              ? Center(child: Text(l.emailNotFound))
              : SafeArea(
                  top: false,
                  child: Column(
                    children: [
                      const SenderVerdictBanner(),
                      const DeliveryBanner(),
                      Expanded(
                        child: SingleChildScrollView(
                          child: ResponsiveCenter(
                            maxWidth: 800,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                HeaderView(),
                                // Desktop: actions bar between header and body
                                if (isWide)
                                  Container(
                                    margin: const EdgeInsets.fromLTRB(
                                      16,
                                      0,
                                      16,
                                      16,
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 8,
                                    ),
                                    decoration: BoxDecoration(
                                      border: Border(
                                        bottom: BorderSide(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .outlineVariant
                                              .withValues(alpha: 0.5),
                                        ),
                                      ),
                                    ),
                                    child: const DesktopActionsBar(),
                                  )
                                else
                                  const SizedBox(height: 8),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                  ),
                                  child: email.isDownloaded
                                      ? EmailBodyView(email: email)
                                      : const EmailNotDownloadedView(),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
        );
      },
    );
  }
}
