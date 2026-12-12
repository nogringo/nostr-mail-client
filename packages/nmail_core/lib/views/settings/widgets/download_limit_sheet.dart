import 'package:flutter/material.dart';

class DownloadLimitSheet extends StatelessWidget {
  const DownloadLimitSheet({
    super.key,
    required this.title,
    required this.options,
  });

  final String title;
  final Widget options;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      top: false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: Text(title, style: theme.textTheme.titleLarge),
          ),
          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 16),
              child: options,
            ),
          ),
        ],
      ),
    );
  }
}
