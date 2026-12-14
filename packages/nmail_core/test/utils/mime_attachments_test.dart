import 'dart:convert';

import 'package:enough_mail_plus/enough_mail.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nmail_core/utils/mime_attachments.dart';

const _innermost =
    'From: bank@example.test\r\n'
    'To: me@example.test\r\n'
    'Subject: Statement\r\n'
    'Content-Type: text/plain; charset=utf-8\r\n'
    '\r\n'
    'Your statement.\r\n';

final _inner =
    'From: shop@example.test\r\n'
    'To: me@example.test\r\n'
    'Subject: Receipt\r\n'
    'Content-Type: multipart/mixed; boundary="INNER"\r\n'
    '\r\n'
    '--INNER\r\n'
    'Content-Type: text/plain; charset=utf-8\r\n'
    '\r\n'
    'See attached.\r\n'
    '--INNER\r\n'
    'Content-Type: application/pdf; name="receipt.pdf"\r\n'
    'Content-Disposition: attachment; filename="receipt.pdf"\r\n'
    'Content-Transfer-Encoding: base64\r\n'
    '\r\n'
    '${base64.encode(utf8.encode('%PDF-1.4 receipt'))}\r\n'
    '--INNER\r\n'
    'Content-Type: message/rfc822\r\n'
    'Content-Disposition: attachment; filename="statement.eml"\r\n'
    '\r\n'
    '$_innermost'
    '--INNER--\r\n';

final _outer =
    'From: me@example.test\r\n'
    'To: court@example.test\r\n'
    'Subject: Evidence\r\n'
    'Content-Type: multipart/mixed; boundary="OUTER"\r\n'
    '\r\n'
    '--OUTER\r\n'
    'Content-Type: multipart/alternative; boundary="ALT"\r\n'
    '\r\n'
    '--ALT\r\n'
    'Content-Type: text/plain; charset=utf-8\r\n'
    '\r\n'
    'Two files.\r\n'
    '--ALT\r\n'
    'Content-Type: text/html; charset=utf-8\r\n'
    '\r\n'
    '<p>Two files.</p>\r\n'
    '--ALT--\r\n'
    '--OUTER\r\n'
    'Content-Type: message/rfc822\r\n'
    'Content-Disposition: attachment; filename="receipt.eml"\r\n'
    '\r\n'
    '$_inner'
    '--OUTER\r\n'
    'Content-Type: text/plain; name="notes.txt"\r\n'
    'Content-Disposition: attachment; filename="notes.txt"\r\n'
    '\r\n'
    'Some notes.\r\n'
    '--OUTER--\r\n';

List<String?> _names(List<MimePart> parts) => [
  for (final part in parts) part.decodeFileName(),
];

void main() {
  group('mimeAttachments', () {
    test('keeps an attached email whole instead of listing its parts', () {
      final outer = MimeMessage.parseFromData(utf8.encode(_outer));
      expect(_names(mimeAttachments(outer)), ['receipt.eml', 'notes.txt']);
    });

    test('reads the attachments of an attached email from its bytes', () {
      final outer = MimeMessage.parseFromData(utf8.encode(_outer));
      final eml = mimeAttachments(outer).first.decodeContentBinary()!;

      final inner = MimeMessage.parseFromData(eml);
      expect(inner.decodeSubject(), 'Receipt');
      final parts = mimeAttachments(inner);
      expect(_names(parts), ['receipt.pdf', 'statement.eml']);
      expect(
        utf8.decode(parts.first.decodeContentBinary()!),
        '%PDF-1.4 receipt',
      );

      final innermost = MimeMessage.parseFromData(
        parts.last.decodeContentBinary()!,
      );
      expect(innermost.decodeSubject(), 'Statement');
      expect(innermost.decodeTextPlainPart()?.trim(), 'Your statement.');
      expect(mimeAttachments(innermost), isEmpty);
    });

    test('lists nothing for a message without attachments', () {
      final message = MimeMessage.parseFromData(utf8.encode(_innermost));
      expect(mimeAttachments(message), isEmpty);
    });
  });
}
