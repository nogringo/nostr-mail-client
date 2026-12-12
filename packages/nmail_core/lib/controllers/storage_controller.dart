import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/services/storage_usage_service.dart';
import 'package:nmail_core/utils/toast_helper.dart';

class StorageController extends ChangeNotifier {
  StorageController() {
    _measure();
  }

  final _service = GetIt.I<StorageUsageService>();

  /// Null until the first measure lands.
  StorageUsage? usage;
  bool isFreeing = false;
  bool _isDisposed = false;

  Future<void> freeSpace(BuildContext context) async {
    final l = AppLocalizations.of(context);
    _update(() => isFreeing = true);
    try {
      await _service.freeSpace();
    } catch (error) {
      if (context.mounted) {
        ToastHelper.error(context, l.storageFreeSpaceFailed(error.toString()));
      }
    }
    await _measure();
    _update(() => isFreeing = false);
  }

  Future<void> _measure() async {
    final measured = await _service.measure();
    _update(() => usage = measured);
  }

  void _update(VoidCallback change) {
    change();
    if (!_isDisposed) notifyListeners();
  }

  @override
  void dispose() {
    _isDisposed = true;
    super.dispose();
  }
}
