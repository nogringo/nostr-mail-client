import 'package:nostr_mail/nostr_mail.dart';

/// Leaves a DVM time to answer before its silence means anything.
const schedulerDvmAnswerGrace = Duration(hours: 1);

/// nostr_event_scheduler stops looking for the missing feedback of a published
/// email a day after its send time: a DVM may have answered without us knowing.
const _feedbackWindow = Duration(days: 1);

/// The DVMs that sent nothing since an email another DVM answered for.
///
/// Without that other answer, the requests may simply not have left the device.
Set<String> silentSchedulerDvms(List<ScheduledEmail> emails, DateTime now) {
  final lastHeard = <String, DateTime>{};
  for (final email in emails) {
    for (final dvm in email.dvms.where((dvm) => dvm.hasAnswered)) {
      final heardAt = dvm.lastFeedbackAt ?? email.createdAt;
      final known = lastHeard[dvm.pubkey];
      if (known == null || heardAt.isAfter(known)) {
        lastHeard[dvm.pubkey] = heardAt;
      }
    }
  }

  bool isConclusive(ScheduledEmail email) =>
      now.isAfter(email.createdAt.add(schedulerDvmAnswerGrace)) &&
      now.isBefore(email.scheduleAt.add(_feedbackWindow)) &&
      email.dvms.any((dvm) => dvm.hasAnswered);

  return {
    for (final email in emails.where(isConclusive))
      for (final dvm in email.dvms)
        if (!dvm.hasAnswered &&
            !(lastHeard[dvm.pubkey]?.isAfter(email.createdAt) ?? false))
          dvm.pubkey,
  };
}
