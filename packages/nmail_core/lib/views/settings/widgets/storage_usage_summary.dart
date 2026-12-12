import 'package:flutter/material.dart';

import 'storage_usage_bar.dart';

/// The space taken in total, over a bar showing how it splits.
class StorageUsageSummary extends StatelessWidget {
  const StorageUsageSummary({
    super.key,
    required this.total,
    required this.segments,
  });

  /// Null until the first measure lands.
  final String? total;
  final List<StorageUsageSegment> segments;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(total ?? '', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 8),
          StorageUsageBar(segments: segments),
        ],
      ),
    );
  }
}
