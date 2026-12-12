import 'dart:typed_data';

import 'package:blossom_cache/blossom_cache.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:idb_shim/idb_client_memory.dart';
import 'package:ndk_drift/ndk_drift.dart';
import 'package:nmail_core/services/storage_usage_service.dart';
import 'package:nostr_mail/nostr_mail.dart';

const _mebibyte = 1024 * 1024;

void main() {
  late NostrMailDatabase mailDatabase;
  late NdkCacheDatabase ndkCacheDatabase;
  late BlossomCache blossomCache;
  late StorageUsageService service;

  setUp(() async {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    mailDatabase = NostrMailDatabase(NativeDatabase.memory());
    ndkCacheDatabase = NdkCacheDatabase.forTesting(NativeDatabase.memory());
    blossomCache = await IdbBlossomCache.open(factory: newIdbFactoryMemory());
    GetIt.I
      ..registerSingleton(mailDatabase)
      ..registerSingleton(ndkCacheDatabase)
      ..registerSingleton<BlossomCache>(blossomCache);
    service = StorageUsageService();
  });

  tearDown(() async {
    await mailDatabase.close();
    await ndkCacheDatabase.close();
    await GetIt.I.reset();
  });

  Future<void> leaveFreePages(int bytes) async {
    final value = 'x' * 4096;
    await ndkCacheDatabase.transaction(() async {
      for (var i = 0; i < bytes ~/ value.length; i++) {
        await ndkCacheDatabase.customStatement(
          'INSERT INTO key_values (key, value) VALUES (?, ?)',
          ['key-$i', value],
        );
      }
    });
    await ndkCacheDatabase.customStatement('DELETE FROM key_values');
  }

  test(
    'counts pinned blobs as large emails, the rest as attachments',
    () async {
      await blossomCache.put(Uint8List(100), pinBy: 'nostr_mail:alice');
      await blossomCache.put(Uint8List(30));

      final usage = await service.measure();

      expect(usage.largeEmailBytes, 100);
      expect(usage.attachmentBytes, 30);
      expect(usage.mail.bytes, greaterThan(0));
      expect(usage.nostrEvents.bytes, greaterThan(0));
    },
  );

  test('leaves a store with little free space alone', () async {
    await leaveFreePages(_mebibyte);
    final before = await service.measure();

    await service.compactIfWasteful();

    expect(
      (await service.measure()).nostrEvents.bytes,
      before.nostrEvents.bytes,
    );
  });

  test('compacts a store whose free pages make up a fifth of it', () async {
    await leaveFreePages(16 * _mebibyte);
    final before = await service.measure();
    expect(before.nostrEvents.freeBytes, greaterThan(8 * _mebibyte));

    await service.compactIfWasteful();

    final after = await service.measure();
    expect(after.nostrEvents.freeBytes, 0);
    expect(after.nostrEvents.bytes, lessThan(before.nostrEvents.bytes));
  });

  test('freeing space keeps pinned blobs and leaves nothing to free', () async {
    final pinned = await blossomCache.put(
      Uint8List(100),
      pinBy: 'nostr_mail:alice',
    );
    final extracted = await blossomCache.put(Uint8List(30));
    await leaveFreePages(_mebibyte);

    await service.freeSpace();

    expect(await blossomCache.head(pinned.sha256), isNotNull);
    expect(await blossomCache.head(extracted.sha256), isNull);
    expect((await service.measure()).freeableBytes, 0);
  });
}
