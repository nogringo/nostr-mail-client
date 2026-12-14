import 'package:enough_mail_plus/enough_mail.dart';

/// The attachments of [message] in tree order, picked as nostr_mail extracts
/// them. An attached email counts as one: the parts inside it are its own.
List<MimePart> mimeAttachments(MimeMessage message) {
  final found = <MimePart>[];
  void walk(MimePart part) {
    final children = part.parts;
    if (children != null && children.isNotEmpty && !_isAttachedEmail(part)) {
      for (final child in children) {
        walk(child);
      }
    } else if (_isAttachment(part)) {
      found.add(part);
    }
  }

  walk(message);
  return found;
}

bool _isAttachedEmail(MimePart part) =>
    part.mediaType.isMessage && _isAttachment(part);

bool _isAttachment(MimePart part) {
  final disposition = part.getHeaderContentDisposition()?.disposition;
  if (disposition == ContentDisposition.attachment) return true;
  final filename = part.decodeFileName();
  return filename != null && filename.isNotEmpty;
}
