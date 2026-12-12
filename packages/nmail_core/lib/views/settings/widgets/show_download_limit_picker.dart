import 'package:flutter/material.dart';

import 'package:nmail_core/utils/responsive_helper.dart';
import 'download_limit_dialog.dart';
import 'download_limit_options_list.dart';
import 'download_limit_sheet.dart';

Future<void> showDownloadLimitPicker(
  BuildContext context, {
  required String title,
  required ValueNotifier<int?> limit,
  required ValueChanged<int?> onSelected,
}) {
  final options = DownloadLimitOptionsList(
    limit: limit,
    onSelected: onSelected,
  );

  if (ResponsiveHelper.isMobile(context)) {
    return showModalBottomSheet(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => DownloadLimitSheet(title: title, options: options),
    );
  }

  return showDialog(
    context: context,
    builder: (_) => DownloadLimitDialog(title: title, options: options),
  );
}
