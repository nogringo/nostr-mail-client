import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';

import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/widgets/error_toast_buttons.dart';

class ToastHelper {
  static void success(
    BuildContext context,
    String message, {
    String? description,
    Duration duration = const Duration(seconds: 5),
  }) {
    toastification.show(
      context: context,
      title: Text(message),
      description: description != null ? Text(description) : null,
      type: ToastificationType.success,
      alignment: Alignment.bottomRight,
      autoCloseDuration: duration,
    );
  }

  static void error(
    BuildContext context,
    String message, {
    String? description,
    Duration duration = const Duration(seconds: 10),
  }) {
    // The toast can sit above the app's localizations.
    final copyLabel = AppLocalizations.of(context).actionCopy;
    final closeLabel = MaterialLocalizations.of(context).closeButtonTooltip;
    toastification.show(
      context: context,
      title: Text(message),
      description: description != null ? Text(description) : null,
      type: ToastificationType.error,
      alignment: Alignment.bottomRight,
      autoCloseDuration: duration,
      closeButton: ToastCloseButton(
        buttonBuilder: (_, onClose) => ErrorToastButtons(
          error: [message, ?description].join('\n'),
          copyLabel: copyLabel,
          closeLabel: closeLabel,
          onClose: onClose,
        ),
      ),
    );
  }

  static void info(
    BuildContext context,
    String message, {
    String? description,
    Duration duration = const Duration(seconds: 5),
  }) {
    toastification.show(
      context: context,
      title: Text(message),
      description: description != null ? Text(description) : null,
      type: ToastificationType.info,
      alignment: Alignment.bottomRight,
      autoCloseDuration: duration,
    );
  }
}
