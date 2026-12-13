import 'dart:io';

import 'package:blossom_cache/blossom_cache_io.dart';
import 'package:flutter/foundation.dart';
import 'package:idb_sqflite/idb_sqflite.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart' as sqflite;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

final _sha256Pattern = RegExp(r'^[0-9a-f]{64}$');

Future<BlossomCache> createBlossomCache() async {
  final support = await getApplicationSupportDirectory();
  final path = p.join(support.path, 'blossom_cache');
  final cache = await FileBlossomCache.open(path: path);

  try {
    final DatabaseFactory factory;
    final String legacyDir;
    if (Platform.isAndroid || Platform.isIOS) {
      factory = sqflite.databaseFactory;
      legacyDir = await factory.getDatabasesPath();
    } else {
      sqfliteFfiInit();
      factory = databaseFactoryFfi;
      legacyDir = path;
    }
    await importLegacyBlossomCache(
      cache,
      factory: factory,
      dbPath: p.join(legacyDir, 'blossom_cache'),
    );
  } catch (error, stack) {
    debugPrint('Nmail could not import the old Blossom cache: $error\n$stack');
  }

  return cache;
}

/// Moves the pinned blobs of the sqflite cache used up to 0.21.1 into [cache],
/// then deletes it. Pinned blobs (pending uploads, scheduled mails) may exist
/// nowhere else; unpinned ones are fetched again when needed.
Future<void> importLegacyBlossomCache(
  BlossomCache cache, {
  required DatabaseFactory factory,
  required String dbPath,
}) async {
  if (!await factory.databaseExists(dbPath)) return;

  final legacy = await IdbBlossomCache.open(
    factory: getIdbFactorySqflite(factory),
    dbName: dbPath,
  );
  try {
    for (final blob in await legacy.list()) {
      if (!blob.pinned || !_sha256Pattern.hasMatch(blob.sha256)) continue;
      final bytes = await legacy.get(blob.sha256);
      if (bytes == null) continue;
      await cache.put(bytes, sha256: blob.sha256, type: blob.type);
      for (final holder in blob.pinnedBy) {
        await cache.pin(blob.sha256, by: holder);
      }
    }
  } finally {
    await legacy.close();
  }
  await factory.deleteDatabase(dbPath);
}
