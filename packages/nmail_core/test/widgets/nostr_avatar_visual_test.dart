import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:ndk/ndk.dart';
import 'package:nmail_core/services/author_blob_service.dart';
import 'package:nmail_core/widgets/nostr_avatar_visual.dart';

// A 1x1 transparent PNG.
final _png = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAACklEQVR4nGMAAQAABQABDQottAAAAABJRU5ErkJggg==',
);

class _Blobs implements AuthorBlobService {
  _Blobs(this.bytes);

  final Uint8List? bytes;
  final authors = <String?>[];

  @override
  Future<T> load<T>(
    String url, {
    required String? author,
    required Future<T> Function(Uint8List bytes) read,
  }) async {
    authors.add(author);
    return read(bytes ?? (throw StateError('Found nowhere')));
  }

  @override
  void dispose() {}
}

void main() {
  final pubkey = 'a' * 64;
  final profile = Metadata(pubKey: pubkey, name: 'Paul');

  testWidgets('a given name replaces the profile name for the initial', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: NostrAvatarVisual(pubkey: pubkey, metadata: profile),
      ),
    );
    expect(find.text('P'), findsOneWidget);

    await tester.pumpWidget(
      MaterialApp(
        home: NostrAvatarVisual(
          pubkey: pubkey,
          metadata: profile,
          name: 'Tonton',
        ),
      ),
    );
    expect(find.text('T'), findsOneWidget);
  });

  group('a profile picture', () {
    final withPicture = Metadata(
      pubKey: pubkey,
      name: 'Paul',
      picture: 'https://example.com/me.png',
    );

    Future<_Blobs> pump(WidgetTester tester, Uint8List? bytes) async {
      final blobs = _Blobs(bytes);
      GetIt.I.registerSingleton<AuthorBlobService>(blobs);
      addTearDown(() {
        imageCache.clear();
        return GetIt.I.reset();
      });
      await tester.runAsync(() async {
        await tester.pumpWidget(
          MaterialApp(
            home: Center(
              child: NostrAvatarVisual(pubkey: pubkey, metadata: withPicture),
            ),
          ),
        );
        await Future<void>.delayed(const Duration(milliseconds: 200));
      });
      await tester.pump();
      return blobs;
    }

    testWidgets('fills the circle, without the initial behind it', (
      tester,
    ) async {
      final blobs = await pump(tester, _png);

      expect(tester.widget<RawImage>(find.byType(RawImage)).image, isNotNull);
      expect(tester.getSize(find.byType(ClipOval)), const Size(40, 40));
      expect(find.text('P'), findsNothing);
      expect(blobs.authors, [pubkey]);
    });

    testWidgets('leaves the initial when it cannot be found', (tester) async {
      await pump(tester, null);

      expect(find.text('P'), findsOneWidget);
      expect(tester.getSize(find.byType(CircleAvatar)), const Size(40, 40));
    });
  });
}
