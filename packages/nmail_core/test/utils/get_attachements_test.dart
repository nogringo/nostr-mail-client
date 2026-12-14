import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/utils/get_attachements.dart';

void main() {
  group('Attachment utils', () {
    test('formatFileSize formats bytes, KB, MB and GB', () {
      final l = lookupAppLocalizations(const Locale('en'));
      expect(formatFileSize(512, l), '512 B');
      expect(formatFileSize(1536, l), '1.5 KB');
      expect(formatFileSize(2 * 1024 * 1024, l), '2.0 MB');
      expect(formatFileSize(3 * 1024 * 1024 * 1024, l), '3.0 GB');
    });

    test('formatFileSize uses the locale units and decimal separator', () {
      final l = lookupAppLocalizations(const Locale('fr'));
      expect(formatFileSize(512, l), '512 o');
      expect(formatFileSize(1536, l), '1,5 Ko');
      expect(formatFileSize(3 * 1024 * 1024 * 1024, l), '3,0 Go');
    });

    test('formatFileSizes rounds the parts to add up to the total', () {
      final l = lookupAppLocalizations(const Locale('en'));
      const tenth = 1024 * 1024 / 10;
      final sizes = formatFileSizes([
        (29.4 * tenth).round(),
        (73.3 * tenth).round(),
        (358.45 * tenth).round(),
      ], l);
      expect(sizes.total, '46.1 MB');
      expect(sizes.parts, ['2.9 MB', '7.3 MB', '35.9 MB']);
    });

    test('formatFileSizes shows every part in the unit of the total', () {
      final l = lookupAppLocalizations(const Locale('fr'));
      final sizes = formatFileSizes([0, 300 * 1024, 2 * 1024 * 1024], l);
      expect(sizes.total, '2,3 Mo');
      expect(sizes.parts, ['0 Mo', '0,3 Mo', '2,0 Mo']);
      expect(formatFileSizes([0, 200], l).parts, ['0 o', '200 o']);
    });

    test('formatFileSizes shows a part too small to round up as under a '
        'tenth', () {
      final l = lookupAppLocalizations(const Locale('fr'));
      final sizes = formatFileSizes([40 * 1024, 2 * 1024 * 1024], l);
      expect(sizes.total, '2,0 Mo');
      expect(sizes.parts, ['< 0,1 Mo', '2,0 Mo']);
    });

    test(
      'isImageFile detects supported image extensions case-insensitively',
      () {
        expect(isImageFile('photo.JPG'), isTrue);
        expect(isImageFile('avatar.webp'), isTrue);
        expect(isImageFile('document.pdf'), isFalse);
      },
    );

    test('isPdfFile only accepts pdf extensions case-insensitively', () {
      expect(isPdfFile('invoice.PDF'), isTrue);
      expect(isPdfFile('invoice.pdf.backup'), isFalse);
    });

    test('getAttachmentIcon maps common attachment groups', () {
      expect(getAttachmentIcon('image.png'), Icons.image);
      expect(getAttachmentIcon('file.pdf'), Icons.picture_as_pdf);
      expect(getAttachmentIcon('archive.zip'), Icons.folder_zip);
      expect(getAttachmentIcon('source.dart'), Icons.code);
      expect(getAttachmentIcon('unknown.bin'), Icons.attach_file);
      expect(getAttachmentIcon('forward.EML'), Icons.email_outlined);
    });

    test('attachmentKind opens an email by its type or its extension', () {
      AttachmentKind kind(String name, String type) =>
          attachmentKind(name, contentType: type, size: 10);
      expect(kind('a.eml', 'application/octet-stream'), AttachmentKind.email);
      expect(kind('attachment', 'message/rfc822'), AttachmentKind.email);
      expect(kind('a.txt', 'Message/RFC822'), AttachmentKind.email);
      expect(kind('scan.png', 'image/png'), AttachmentKind.image);
      expect(kind('scan.pdf', 'application/pdf'), AttachmentKind.pdf);
      expect(kind('notes', 'text/plain'), AttachmentKind.text);
      expect(kind('data.CSV', 'application/octet-stream'), AttachmentKind.text);
      expect(kind('page.html', 'text/html'), AttachmentKind.other);
    });

    test('attachmentKind saves a text too long to preview', () {
      expect(
        attachmentKind('big.log', contentType: 'text/plain', size: 2 << 20),
        AttachmentKind.other,
      );
    });

    test('attachmentFilename gives an attached email the .eml extension', () {
      final l = lookupAppLocalizations(const Locale('en'));
      String name(String? filename, String type) =>
          attachmentFilename(filename, contentType: type, l: l);
      expect(name('Re: Invoice', 'message/rfc822'), 'Re_ Invoice.eml');
      expect(name('mail.EML', 'message/rfc822'), 'mail.EML');
      expect(name(null, 'message/rfc822'), 'email.eml');
      expect(name(null, 'application/pdf'), 'attachment');
      expect(name('scan.pdf', 'application/pdf'), 'scan.pdf');
    });
  });
}
