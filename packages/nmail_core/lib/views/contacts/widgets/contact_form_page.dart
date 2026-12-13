import 'package:flutter/material.dart';
import 'package:nostr_address_book/nostr_address_book.dart';

import '../../../controllers/contact_form_controller.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/models/address_book_contact_form.dart';
import 'package:nmail_core/utils/responsive_helper.dart';
import 'package:nmail_core/widgets/controller_builder.dart';
import 'contact_form_fields.dart';
import 'package:nmail_core/views/shared/signer_requests_button.dart';

class ContactFormPage extends StatelessWidget {
  final AddressBookContact? contact;
  final AddressBookContactForm? initialForm;

  const ContactFormPage({super.key, this.contact, this.initialForm});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);

    return ControllerBuilder(
      create: () =>
          ContactFormController(contact: contact, initialForm: initialForm),
      builder: (context, controller) {
        return Scaffold(
          appBar: AppBar(
            title: Text(
              controller.isEditing
                  ? l.contactsEditTitle
                  : l.contactsCreateTitle,
            ),
            actionsPadding: .only(right: 8),
            actions: [
              const SignerRequestsButton(),
              const SizedBox(width: 8),
              ListenableBuilder(
                listenable: controller,
                builder: (context, _) => FilledButton(
                  onPressed: controller.isSaving || !controller.canSave
                      ? null
                      : () => _save(context, controller),
                  child: controller.isSaving
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(l.contactsSave),
                ),
              ),
            ],
          ),
          body: SingleChildScrollView(
            child: ResponsiveCenter(
              maxWidth: 560,
              padding: const EdgeInsets.all(16),
              child: ContactFormFields(controller: controller),
            ),
          ),
        );
      },
    );
  }

  Future<void> _save(
    BuildContext context,
    ContactFormController controller,
  ) async {
    final saved = await controller.save();
    if (saved && context.mounted) {
      Navigator.pop(context);
    }
  }
}
