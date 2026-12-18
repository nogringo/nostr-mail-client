import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import 'package:nmail_core/controllers/settings_controller.dart';
import 'package:nmail_core/models/mailbox.dart';
import 'package:nmail_core/utils/responsive_helper.dart';

/// Rebuilds when [mailbox] starts or stops showing its open email beside its
/// list.
class ReadingPaneBuilder extends StatelessWidget {
  const ReadingPaneBuilder({
    super.key,
    required this.mailbox,
    required this.builder,
  });

  /// Null for an email opened from a share link, which has no list.
  final Mailbox? mailbox;
  final Widget Function(BuildContext context, bool hasReadingPane) builder;

  /// Requests list senders, whose emails open from a page of their own.
  static bool fits(BuildContext context, Mailbox? mailbox) =>
      mailbox != null &&
      !mailbox.isRequests &&
      MediaQuery.sizeOf(context).width >= ResponsiveBreakpoints.readingPane;

  static bool isActive(BuildContext context, Mailbox? mailbox) =>
      GetIt.I<SettingsController>().readingPane.value && fits(context, mailbox);

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: GetIt.I<SettingsController>().readingPane,
    builder: (context, _, _) => builder(context, isActive(context, mailbox)),
  );
}
