import 'dart:convert';

import 'package:collection/collection.dart';
import 'package:enough_mail_plus/enough_mail.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';

import 'package:nmail_core/app/routes/app_router.dart';
import 'package:nmail_core/controllers/settings_controller.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/models/email_person.dart';
import 'package:nmail_core/utils/get_attachements.dart';
import 'package:nmail_core/utils/inline_image_source.dart';
import 'package:nmail_core/utils/mime_attachments.dart';
import 'package:nmail_core/utils/nostr_utils.dart';
import 'package:nmail_core/utils/prepare_email_html.dart';
import 'package:nmail_core/utils/safe_filename.dart';
import 'package:nmail_core/views/email/attachment_actions.dart';

/// An attachment of an attached email, held in memory with it.
class AttachedPart {
  AttachedPart({
    required this.filename,
    required this.contentType,
    required this.bytes,
  });

  /// As the sender wrote it, or null when they gave none.
  final String? filename;
  final String contentType;
  final Uint8List bytes;

  late final Future<Uint8List?> data = Future.value(bytes);
}

/// An email attached to another one, read from its `.eml` bytes.
class AttachedEmailController extends ChangeNotifier
    implements InlineImageSource {
  AttachedEmailController(Future<Uint8List?> data)
    : _showImages = GetIt.I<SettingsController>().alwaysLoadImages.value {
    _load(data);
  }

  bool isLoading = true;

  /// Null when the bytes could not be loaded or read as an email.
  MimeMessage? message;

  String? source;
  EmailHtml? emailHtml;
  String plainText = '';
  List<AttachedPart> attachments = const [];
  bool showRecipients = false;

  bool _showImages;
  bool _isDisposed = false;
  final Map<String, Uint8List?> _inlineImages = {};

  bool get showImages => _showImages;

  @override
  void dispose() {
    _isDisposed = true;
    super.dispose();
  }

  Future<void> _load(Future<Uint8List?> data) async {
    Uint8List? bytes;
    try {
      bytes = await data;
    } catch (_) {}
    if (_isDisposed) return;
    if (bytes != null && bytes.isNotEmpty) _read(bytes);
    isLoading = false;
    notifyListeners();
  }

  /// A malformed or deeply nested email can make the parser throw, a stack
  /// overflow included: it then shows as one that cannot be read.
  void _read(Uint8List bytes) {
    try {
      final message = MimeMessage.parseFromData(bytes);
      this.message = message;
      _buildEmailHtml();
      if (emailHtml == null) plainText = message.decodeTextPlainPart() ?? '';

      // An image the body displays inline is part of the message, not
      // something to offer for download alongside it.
      final inlineCids = emailHtml?.inlineImageCids ?? const <String>{};
      attachments = [
        for (final part in mimeAttachments(message))
          if (!inlineCids.contains(
            normalizeContentId(part.getHeaderValue('content-id')),
          ))
            if (part.decodeContentBinary() case final bytes?
                when bytes.isNotEmpty)
              AttachedPart(
                filename: part.decodeFileName(),
                contentType:
                    part.getHeaderContentType()?.mediaType.text ??
                    'application/octet-stream',
                bytes: bytes,
              ),
      ];
      source = utf8.decode(bytes, allowMalformed: true);
    } catch (_) {
      message = null;
      emailHtml = null;
      attachments = const [];
    }
  }

  void _buildEmailHtml() {
    final html = message?.decodeTextHtmlPart();
    emailHtml = html == null || html.isEmpty
        ? null
        : prepareEmailHtml(html, allowRemoteImages: _showImages);
  }

  EmailPerson get sender {
    final message = this.message!;
    return _personOf(
      message.from?.firstOrNull ?? message.sender ?? MailAddress(null, ''),
    );
  }

  static EmailPerson _personOf(MailAddress address) {
    final pubkey = address.email.contains('@nostr')
        ? extractPubkeyFromAddress(address.email)
        : null;
    return pubkey == null
        ? EmailPerson.email(address)
        : EmailPerson.nostr(pubkey, address: address);
  }

  void toggleRecipients() {
    showRecipients = !showRecipients;
    notifyListeners();
  }

  void loadImages() {
    _showImages = true;
    _buildEmailHtml();
    notifyListeners();
  }

  @override
  Uint8List? resolvedInlineImage(String contentId) => _inlineImages[contentId];

  @override
  Future<Uint8List?> inlineImageBytes(String contentId) {
    final message = this.message;
    if (message == null) return Future.value();
    return Future.value(
      _inlineImages.putIfAbsent(
        contentId,
        () => inlineImageFromMime(message, contentId),
      ),
    );
  }

  void openPart(
    AttachedPart part, {
    required String filename,
    required AttachmentKind kind,
  }) {
    openAttachment(filename: filename, kind: kind, load: () => part.data);
  }

  Future<void> downloadAllAttachments() {
    final l = AppLocalizations.of(AppRouter.rootContext!);
    return saveAllAttachments(
      [
        for (final part in attachments)
          (
            filename: attachmentFilename(
              part.filename,
              contentType: part.contentType,
              l: l,
            ),
            load: () => part.data,
          ),
      ],
      zipName: safeFilename(message?.decodeSubject()) ?? l.emailDefaultFilename,
    );
  }
}
