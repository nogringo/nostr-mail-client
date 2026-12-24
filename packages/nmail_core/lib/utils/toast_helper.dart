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
    _show(
      context,
      message,
      description: description,
      type: ToastificationType.success,
      duration: duration,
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
    _show(
      context,
      message,
      description: description,
      type: ToastificationType.error,
      duration: duration,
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
    _show(
      context,
      message,
      description: description,
      type: ToastificationType.info,
      duration: duration,
    );
  }

  static void _show(
    BuildContext context,
    String message, {
    required String? description,
    required ToastificationType type,
    required Duration duration,
    ToastCloseButton closeButton = const ToastCloseButton(),
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    toastification.show(
      context: context,
      title: Text(message),
      description: description != null ? Text(description) : null,
      type: type,
      alignment: Alignment.bottomRight,
      autoCloseDuration: duration,
      backgroundColor: colorScheme.brightness == Brightness.dark
          ? colorScheme.surfaceContainerHigh
          : colorScheme.surfaceContainerLowest,
      foregroundColor: colorScheme.onSurface,
      borderSide: BorderSide(color: colorScheme.outlineVariant),
      closeButton: closeButton,
    );
  }
}
