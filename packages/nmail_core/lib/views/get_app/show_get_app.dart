import 'package:flutter/material.dart';

import 'package:nmail_core/utils/responsive_helper.dart';
import 'widgets/get_app_content.dart';

Future<void> showGetApp(BuildContext context) {
  if (ResponsiveHelper.isMobile(context)) {
    return showModalBottomSheet(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => const SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(16, 0, 16, 8),
          child: GetAppContent(),
        ),
      ),
    );
  }

  return showDialog(
    context: context,
    builder: (_) => Dialog(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 440),
        child: const Stack(
          children: [
            SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(24, 32, 24, 12),
              child: GetAppContent(),
            ),
            PositionedDirectional(top: 8, end: 8, child: CloseButton()),
          ],
        ),
      ),
    ),
  );
}
