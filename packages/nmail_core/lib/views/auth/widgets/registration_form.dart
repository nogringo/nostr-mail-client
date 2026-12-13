import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import '../../../controllers/auth_controller.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/utils/language_tags.dart';

class RegistrationForm extends StatelessWidget {
  const RegistrationForm({super.key});

  AuthController get controller => GetIt.I<AuthController>();

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final language = controller.appLanguageTag(context);
    return ListenableBuilder(
      listenable: Listenable.merge([
        controller.isLoading,
        controller.usernameController,
        controller.shareLanguage,
      ]),
      builder: (context, _) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l.authRegisterPrompt,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: controller.usernameController,
            enabled: !controller.isLoading.value,
            textCapitalization: TextCapitalization.words,
            onSubmitted: (value) {
              if (value.trim().isEmpty) return;
              if (controller.isLoading.value) return;
              controller.register();
            },
            decoration: InputDecoration(
              labelText: l.authDisplayNameLabel,
              hintText: l.authDisplayNameHint,
              helperText: l.authDisplayNamePublicHelper,
              helperMaxLines: 2,
              prefixIcon: const Icon(Icons.person_outline),
            ),
          ),
          if (language != null) ...[
            const SizedBox(height: 8),
            SwitchListTile(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              title: Text(l.authShareLanguage),
              subtitle: Text(
                l.authShareLanguageBenefit(
                  languageTagName(language) ?? language,
                ),
              ),
              value: controller.shareLanguage.value,
              onChanged: controller.isLoading.value
                  ? null
                  : (value) => controller.shareLanguage.value = value,
            ),
          ],
          const SizedBox(height: 24),
          OutlinedButton(
            onPressed:
                controller.usernameController.text.trim().isEmpty ||
                    controller.isLoading.value
                ? null
                : controller.register,
            child: Text(l.actionContinue),
          ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: controller.isLoading.value
                ? null
                : () {
                    controller.isRegistering.value = false;
                    controller.usernameController.clear();
                  },
            child: Text(l.authBackToLogin),
          ),
        ],
      ),
    );
  }
}
