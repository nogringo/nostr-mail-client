import 'package:flutter_test/flutter_test.dart';
import 'package:nmail_core/utils/silent_scheduler_dvms.dart';
import 'package:nostr_mail/nostr_mail.dart';

final _now = DateTime.utc(2026, 12, 22, 12);

ScheduledEmailDvm _answered(String pubkey, {Duration ago = Duration.zero}) =>
    ScheduledEmailDvm(
      pubkey: pubkey,
      status: ScheduledEmailStatus.published,
      lastFeedbackAt: _now.subtract(ago),
    );

ScheduledEmailDvm _pending(String pubkey) =>
    ScheduledEmailDvm(pubkey: pubkey, status: ScheduledEmailStatus.pending);

ScheduledEmail _email(
  List<ScheduledEmailDvm> dvms, {
  Duration createdAgo = const Duration(hours: 2),
  Duration sentAgo = Duration.zero,
}) => ScheduledEmail(
  packageId: 'package',
  scheduleAt: _now.subtract(sentAgo),
  from: null,
  to: const [],
  cc: const [],
  bcc: const [],
  subject: '',
  bodyPreview: '',
  isPublic: false,
  attachmentNames: const [],
  status: ScheduledEmailStatus.published,
  dvms: dvms,
  createdAt: _now.subtract(createdAgo),
);

void main() {
  test('a DVM is silent when only another one answered', () {
    final email = _email([_answered('a'), _pending('b')]);
    expect(silentSchedulerDvms([email], _now), {'b'});
  });

  test('no DVM is silent when none answered', () {
    final email = _email([_pending('a'), _pending('b')]);
    expect(silentSchedulerDvms([email], _now), isEmpty);
  });

  test('a DVM has an hour to answer', () {
    final email = _email([
      _answered('a'),
      _pending('b'),
    ], createdAgo: const Duration(minutes: 59));
    expect(silentSchedulerDvms([email], _now), isEmpty);
  });

  test('an email sent over a day ago proves nothing', () {
    final email = _email(
      [_answered('a'), _pending('b')],
      createdAgo: const Duration(days: 3),
      sentAgo: const Duration(days: 2),
    );
    expect(silentSchedulerDvms([email], _now), isEmpty);
  });

  test('a DVM heard from since the unanswered email is not silent', () {
    final unanswered = _email([_answered('a'), _pending('b')]);
    ScheduledEmail other(Duration ago) =>
        _email([_answered('b', ago: ago)], createdAgo: const Duration(days: 1));

    expect(
      silentSchedulerDvms([unanswered, other(const Duration(hours: 1))], _now),
      isEmpty,
    );
    expect(
      silentSchedulerDvms([unanswered, other(const Duration(hours: 3))], _now),
      {'b'},
    );
  });
}
