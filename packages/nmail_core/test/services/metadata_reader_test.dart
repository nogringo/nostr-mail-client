import 'package:flutter_test/flutter_test.dart';
import 'package:ndk/entities.dart';
import 'package:ndk/ndk.dart';
import 'package:ndk/shared/nips/nip01/bip340.dart';
import 'package:ndk/shared/nips/nip01/key_pair.dart';

import 'package:nmail_core/services/metadata_reader.dart';
import 'package:nmail_core/services/relay_list_discovery.dart';

import '../helpers/test_relay.dart';

void main() {
  late TestRelay writeRelay;
  late TestRelay hintRelay;
  late KeyPair author;
  late Ndk ndk;
  late RelayListDiscovery discovery;
  late MetadataReader reader;

  Future<Nip01Event> sign({
    required int kind,
    List<List<String>> tags = const [],
    String content = '',
  }) =>
      Bip340EventSigner(
        privateKey: author.privateKey,
        publicKey: author.publicKey,
      ).sign(
        Nip01Event(
          pubKey: author.publicKey,
          kind: kind,
          tags: tags,
          content: content,
        ),
      );

  setUp(() async {
    writeRelay = await TestRelay.start();
    hintRelay = await TestRelay.start();
    author = Bip340.generatePrivateKey();
    ndk = Ndk(
      NdkConfig(
        cache: MemCacheManager(),
        eventVerifier: Bip340EventVerifier(useIsolate: false),
        bootstrapRelays: const [],
        logLevel: LogLevel.off,
      ),
    );
    await ndk.config.cache.saveEvent(
      await sign(
        kind: Nip65.kKind,
        tags: [
          ['r', writeRelay.url],
        ],
      ),
    );
    hintRelay.events.add(
      Nip01EventModel.fromEntity(
        await sign(kind: Metadata.kKind, content: '{"name":"Scheduler"}'),
      ).toJson(),
    );
    discovery = RelayListDiscovery(ndk);
    reader = MetadataReader(ndk, discovery);
  });

  tearDown(() async {
    discovery.dispose();
    await ndk.destroy();
    await writeRelay.stop();
    await hintRelay.stop();
  });

  test('finds a profile only a hint relay holds', () async {
    expect((await reader.read(author.publicKey).future).value, isNull);

    final found = await reader
        .read(author.publicKey, hintRelays: [hintRelay.url])
        .future;
    expect(found.value?.name, 'Scheduler');
  });
}
