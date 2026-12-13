import 'dart:io';
import 'dart:typed_data';

import 'package:blossom_cache/blossom_cache_io.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:idb_sqflite/idb_sqflite.dart';
import 'package:nmail_core/services/blossom_cache_factory_io.dart';
import 'package:path/path.dart' as p;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  sqfliteFfiInit();

  late Directory dir;
  late String legacyPath;
  late FileBlossomCache cache;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('blossom_cache_test');
    legacyPath = p.join(dir.path, 'blossom_cache');
    cache = await FileBlossomCache.open(path: p.join(dir.path, 'files'));
  });

  tearDown(() async {
    await cache.close();
    await dir.delete(recursive: true);
  });

  test(
    'moves pinned blobs with their holders, then deletes the old cache',
    () async {
      final legacy = await IdbBlossomCache.open(
        factory: getIdbFactorySqflite(databaseFactoryFfi),
        dbName: legacyPath,
      );
      final pinned = await legacy.put(
        Uint8List.fromList([1, 2, 3]),
        type: 'image/png',
        pinBy: 'alice',
      );
      await legacy.pin(pinned.sha256, by: 'bob');
      final unpinned = await legacy.put(Uint8List.fromList([4, 5]));
      await legacy.close();

      await importLegacyBlossomCache(
        cache,
        factory: databaseFactoryFfi,
        dbPath: legacyPath,
      );

      expect(await cache.get(pinned.sha256), [1, 2, 3]);
      final moved = await cache.head(pinned.sha256);
      expect(moved!.type, 'image/png');
      expect(moved.pinnedBy, {'alice', 'bob'});
      expect(await cache.head(unpinned.sha256), isNull);
      expect(await databaseFactoryFfi.databaseExists(legacyPath), isFalse);
    },
  );

  test('does nothing when there is no old cache', () async {
    await importLegacyBlossomCache(
      cache,
      factory: databaseFactoryFfi,
      dbPath: legacyPath,
    );

    expect(await cache.list(), isEmpty);
    expect(await databaseFactoryFfi.databaseExists(legacyPath), isFalse);
  });
}
