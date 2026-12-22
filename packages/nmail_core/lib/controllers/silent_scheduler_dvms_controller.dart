import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:nostr_mail/nostr_mail.dart';

import 'package:nmail_core/services/nostr_mail_service.dart';
import 'package:nmail_core/utils/silent_scheduler_dvms.dart';

class SilentSchedulerDvmsController extends ChangeNotifier {
  SilentSchedulerDvmsController() {
    _subscription = GetIt.I<NostrMailService>()
        .watchSyncedScheduledEmails()
        .listen(_onScheduled, onError: (_) {});
  }

  late final StreamSubscription<List<ScheduledEmail>> _subscription;

  Set<String> pubkeys = const {};

  void _onScheduled(List<ScheduledEmail> emails) {
    final silent = silentSchedulerDvms(emails, DateTime.now());
    if (setEquals(silent, pubkeys)) return;
    pubkeys = silent;
    notifyListeners();
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
