import 'package:flutter/material.dart';

import '../../controllers/create_identity_controller.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/utils/responsive_helper.dart';
import 'package:nmail_core/widgets/controller_builder.dart';
import 'widgets/display_name_field.dart';
import 'widgets/local_part_section.dart';
import 'widgets/bridge_section.dart';
import 'widgets/preview_section.dart';
import 'package:nmail_core/views/shared/signer_requests_button.dart';

class CreateIdentityView extends StatelessWidget {
  const CreateIdentityView({super.key});

  static final GlobalKey<ScaffoldState> _scaffoldKey =
      GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);

    return ControllerBuilder(
      create: CreateIdentityController.new,
      builder: (context, controller) {
        return Scaffold(
          key: _scaffoldKey,
          appBar: AppBar(
            title: Text(l.createIdentityTitle),
            actionsPadding: .only(right: 8),
            actions: [
              const SignerRequestsButton(),
              const SizedBox(width: 8),
              FilledButton(
                onPressed: (controller.isSaving || !controller.isFormValid)
                    ? null
                    : controller.saveIdentity,
                child: controller.isSaving
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(l.actionSave),
              ),
            ],
          ),
          body: SingleChildScrollView(
            child: ResponsiveCenter(
              maxWidth: 500,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DisplayNameField(controller: controller),
                  const SizedBox(height: 24),
                  LocalPartSection(controller: controller),
                  const SizedBox(height: 24),
                  BridgeSection(controller: controller),
                  const SizedBox(height: 32),
                  const Divider(),
                  const SizedBox(height: 16),
                  PreviewSection(controller: controller),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
