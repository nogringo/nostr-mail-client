import 'package:flutter/material.dart';
import 'package:nostr_mail/nostr_mail.dart' show Draft, Email, ScheduledEmail;
import 'package:nmail_core/controllers/compose_controller.dart';
import 'package:nmail_core/models/compose_mode.dart';
import 'package:nmail_core/models/recipient.dart';
import 'package:nmail_core/views/compose/widgets/bottom_toolbar_view.dart';
import 'package:nmail_core/views/compose/widgets/discard_draft_button.dart';
import 'package:nmail_core/views/compose/widgets/scrollable_content_view.dart';
import 'package:nmail_core/views/compose/widgets/send_button_menu.dart';
import 'package:nmail_core/views/shared/signer_requests_button.dart';
import 'package:nmail_core/widgets/controller_builder.dart';

import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/utils/responsive_helper.dart';

class ComposeView extends StatelessWidget {
  const ComposeView({
    super.key,
    this.sourceEmail,
    this.sourceMode,
    this.initialRecipient,
    this.editingScheduled,
    this.editingDraft,
  });

  final Email? sourceEmail;
  final ComposeMode? sourceMode;
  final Recipient? initialRecipient;
  final ScheduledEmail? editingScheduled;
  final Draft? editingDraft;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final isWide = ResponsiveHelper.isNotMobile(context);

    return ControllerBuilder(
      create: () => ComposeController(
        sourceEmail: sourceEmail,
        sourceMode: sourceMode,
        initialRecipient: initialRecipient,
        editingScheduled: editingScheduled,
        editingDraft: editingDraft,
      )..init(),
      builder: (context, controller) => Scaffold(
        appBar: AppBar(
          // A phone's app bar leaves the title too little room beside Send.
          title: isWide ? Text(l.composeTitle) : null,
          actionsPadding: .only(right: 8),
          actions: [
            if (!isWide) ...[
              const SignerRequestsButton(),
              if (!controller.isEditingScheduled)
                DiscardDraftButton(controller: controller),
              const SizedBox(width: 4),
              SendButtonMenu(controller: controller, alignMenuToEnd: true),
            ],
          ],
        ),
        // One tree at any width: a remount would unfocus the field in use.
        body: SafeArea(
          top: false,
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: ScrollableContentView(controller: controller),
                ),
              ),
              if (isWide) BottomToolbarView(controller: controller),
            ],
          ),
        ),
      ),
    );
  }
}
