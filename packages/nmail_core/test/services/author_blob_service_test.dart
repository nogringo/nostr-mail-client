import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:crypto/crypto.dart' as crypto;
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:ndk/ndk.dart';
import 'package:ndk/shared/nips/nip01/bip340.dart';
import 'package:ndk/shared/nips/nip01/key_pair.dart';

import 'package:nmail_core/config/nostr_config.dart';
import 'package:nmail_core/services/author_blob_service.dart';
import 'package:nmail_core/services/metadata_service.dart';
import 'package:nmail_core/services/nostr_mail_service.dart';

import '../helpers/fake_metadata_service.dart';
import '../helpers/test_relay.dart';

class _WriteRelays extends FakeMetadataService {
  _WriteRelays(this.relay);

  final String relay;

  @override
  Future<List<String>> writeRelaysOf(String pubkey) async => [relay];
}

void main() {
  final blob = utf8.encode('a picture');
  final hash = crypto.sha256.convert(blob).toString();
  final brokenUrl = 'https://broken.example.com/$hash.jpg';

  late TestRelay relay;
  late Ndk ndk;
  late KeyPair author;
  late Map<String, List<int>> served;
  late List<String> asked;
  late AuthorBlobService service;

  Future<Nip01Event> serverList(List<String> servers, {int createdAt = 1}) =>
      Bip340EventSigner(
        privateKey: author.privateKey,
        publicKey: author.publicKey,
      ).sign(
        Nip01Event(
          pubKey: author.publicKey,
          kind: blossomServerListKind,
          createdAt: createdAt,
          tags: [
            for (final server in servers) ['server', server],
          ],
          content: '',
        ),
      );

  Future<void> publish(List<String> servers) async => relay.events.add(
    Nip01EventModel.fromEntity(
      await serverList(servers, createdAt: 2),
    ).toJson(),
  );

  Future<Uint8List> load(String url, {String? by}) => service.load(
    url,
    author: by ?? author.publicKey,
    read: (bytes) async => bytes,
  );

  setUp(() async {
    HttpOverrides.global = null;
    relay = await TestRelay.start();
    author = Bip340.generatePrivateKey();
    ndk = Ndk(
      NdkConfig(
        cache: MemCacheManager(),
        eventVerifier: Bip340EventVerifier(useIsolate: false),
        bootstrapRelays: const [],
        logLevel: LogLevel.off,
      ),
    );
    GetIt.I.registerSingleton(ndk);
    GetIt.I.registerSingleton<MetadataService>(_WriteRelays(relay.url));
    served = {};
    asked = [];
    service = AuthorBlobService(
      client: MockClient((request) async {
        asked.add('${request.url}');
        final bytes = served[request.url.host];
        return bytes == null
            ? http.Response('', 404)
            : http.Response.bytes(bytes, 200);
      }),
    );
  });

  tearDown(() async {
    await GetIt.I.reset();
    await ndk.destroy();
    await relay.stop();
  });

  test('asks nobody else while the URL works', () async {
    served['broken.example.com'] = blob;
    await publish(['https://copy.example.com']);

    expect(await load(brokenUrl), blob);
    expect(asked, [brokenUrl]);
  });

  test('finds the file on the servers the author published', () async {
    served['copy.example.com'] = blob;
    await publish([
      'https://broken.example.com',
      'https://empty.example.com',
      'https://copy.example.com/',
    ]);

    expect(await load(brokenUrl), blob);
    expect(asked, [
      brokenUrl,
      'https://empty.example.com/$hash',
      'https://copy.example.com/$hash',
    ]);
  });

  test('skips a server that answers with another file', () async {
    served['wrong.example.com'] = utf8.encode('something else');
    served['copy.example.com'] = blob;
    await publish(['https://wrong.example.com', 'https://copy.example.com']);

    expect(await load(brokenUrl), blob);
  });

  test('asks the relays only when the cached list is not enough', () async {
    await ndk.config.cache.saveEvent(
      await serverList(['https://old.example.com']),
    );
    served['old.example.com'] = blob;
    await publish(['https://copy.example.com']);
    expect(await load(brokenUrl), blob);

    served
      ..clear()
      ..['copy.example.com'] = blob;
    asked.clear();
    expect(await load(brokenUrl), blob);
    expect(asked, [
      brokenUrl,
      'https://old.example.com/$hash',
      'https://copy.example.com/$hash',
    ]);
  });

  test('asks the recommended servers for an author without a list', () async {
    final recommended = NostrConfig.recommendedBlossomServers;
    served[Uri.parse(recommended.last).host] = blob;

    expect(await load(brokenUrl), blob);
    expect(asked, [
      brokenUrl,
      for (final server in recommended) '$server/$hash',
    ]);
  });

  test('a file that cannot be read counts as a broken URL', () async {
    served['broken.example.com'] = utf8.encode('<html>Moved</html>');
    served['copy.example.com'] = blob;
    await publish(['https://copy.example.com']);

    final text = await service.load(
      brokenUrl,
      author: author.publicKey,
      read: (bytes) async {
        final text = utf8.decode(bytes);
        if (text.startsWith('<')) throw const FormatException();
        return text;
      },
    );
    expect(text, 'a picture');
  });

  test('a file found nowhere is not looked up again at once', () async {
    await publish(['https://empty.example.com']);

    await expectLater(load(brokenUrl), throwsA(isA<http.ClientException>()));
    expect(asked, hasLength(2));

    asked.clear();
    await expectLater(load(brokenUrl), throwsA(isA<http.ClientException>()));
    expect(asked, [brokenUrl]);
  });

  test('a URL without a hash, or without an author, just fails', () async {
    await publish(['https://copy.example.com']);
    served['copy.example.com'] = blob;

    const plainUrl = 'https://broken.example.com/me.jpg';
    await expectLater(load(plainUrl), throwsA(isA<http.ClientException>()));
    await expectLater(
      load(brokenUrl, by: ''),
      throwsA(isA<http.ClientException>()),
    );
    expect(asked, [plainUrl, brokenUrl]);
  });
}
