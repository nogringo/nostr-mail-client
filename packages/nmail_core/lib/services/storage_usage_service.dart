import 'package:blossom_cache/blossom_cache.dart';
import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:ndk_drift/ndk_drift.dart';
import 'package:nostr_mail/nostr_mail.dart';

const _mebibyte = 1024 * 1024;

/// What a SQLite store takes on disk, of which [freeBytes] sit in free pages
/// that only a VACUUM gives back.
class StoreSize {
  const StoreSize({required this.bytes, required this.freeBytes});

  final int bytes;
  final int freeBytes;
}

class StorageUsage {
  const StorageUsage({
    required this.mail,
    required this.nostrEvents,
    required this.largeEmailBytes,
    required this.attachmentBytes,
  });

  final StoreSize mail;
  final StoreSize nostrEvents;

  /// Pinned blobs: the encrypted bodies of large emails, which a rebuild
  /// reads again.
  final int largeEmailBytes;

  /// Unpinned blobs: attachments copied out of an email, which the email
  /// gives back on demand.
  final int attachmentBytes;

  int get freeableBytes =>
      mail.freeBytes + nostrEvents.freeBytes + attachmentBytes;
}

/// Measures the local stores and gives back the space nothing needs.
class StorageUsageService {
  final _mailDatabase = GetIt.I<NostrMailDatabase>();
  final _ndkCacheDatabase = GetIt.I<NdkCacheDatabase>();
  final _blossomCache = GetIt.I<BlossomCache>();

  List<GeneratedDatabase> get _databases => [_mailDatabase, _ndkCacheDatabase];

  Future<StorageUsage> measure() async {
    final (mail, nostrEvents, blobs) = await (
      _size(_mailDatabase),
      _size(_ndkCacheDatabase),
      _blossomCache.list(),
    ).wait;
    return StorageUsage(
      mail: mail,
      nostrEvents: nostrEvents,
      largeEmailBytes: blobs
          .where((blob) => blob.pinned)
          .fold(0, (sum, blob) => sum + blob.size),
      attachmentBytes: blobs
          .where((blob) => !blob.pinned)
          .fold(0, (sum, blob) => sum + blob.size),
    );
  }

  /// A VACUUM rewrites the whole file and holds the database while it runs,
  /// so it only runs on its own once free pages make up a fifth of a store.
  Future<void> compactIfWasteful() async {
    for (final database in _databases) {
      try {
        final size = await _size(database);
        if (size.freeBytes >= 8 * _mebibyte &&
            size.freeBytes * 5 >= size.bytes) {
          await database.customStatement('VACUUM');
        }
      } catch (error) {
        debugPrint('Storage compaction failed: $error');
      }
    }
  }

  Future<void> freeSpace() async {
    for (final blob in await _blossomCache.list()) {
      if (!blob.pinned) await _blossomCache.delete(blob.sha256);
    }
    for (final database in _databases) {
      if ((await _size(database)).freeBytes > 0) {
        await database.customStatement('VACUUM');
      }
    }
  }

  Future<StoreSize> _size(GeneratedDatabase database) async {
    Future<int> pragma(String name) async =>
        (await database.customSelect('PRAGMA $name').getSingle()).read<int>(
          name,
        );

    final pageSize = await pragma('page_size');
    return StoreSize(
      bytes: await pragma('page_count') * pageSize,
      freeBytes: await pragma('freelist_count') * pageSize,
    );
  }
}
