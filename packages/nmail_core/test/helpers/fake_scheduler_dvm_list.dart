import 'package:nmail_core/models/scheduler_dvm.dart';
import 'package:nmail_core/services/nostr_mail_service.dart';

/// Holds the scheduler DVM list of the account in memory.
mixin FakeSchedulerDvmList on NostrMailService {
  List<SchedulerDvm> listed = [];

  /// Makes the next edits fail, as when no relay answers.
  bool isUnreachable = false;

  @override
  Future<List<SchedulerDvm>> updateSchedulerDvms(
    List<SchedulerDvm> Function(List<SchedulerDvm> dvms) edit,
  ) async {
    if (isUnreachable) throw StateError('No relay answered');
    return listed = edit(listed);
  }
}
