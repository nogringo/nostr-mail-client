import 'dart:typed_data';

import 'package:crypto/crypto.dart' as crypto;
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:ndk/ndk.dart';

import 'package:nmail_core/config/nostr_config.dart';
import 'package:nmail_core/services/metadata_service.dart';
import 'package:nmail_core/services/nostr_mail_service.dart';
import 'package:nmail_core/utils/blossom_utils.dart';

/// Downloads the files Nostr events link to.
///
/// When a URL stops working, the file is looked up by its hash on the other
/// Blossom servers of its author (BUD-03), or on the recommended ones when the
/// author published no list.
class AuthorBlobService {
  AuthorBlobService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  /// When each file was last found on no server.
  final _misses = <(String author, String sha256), DateTime>{};

  /// Keeps a scrolled list from asking every server again for each avatar it
  /// rebuilds.
  static const _missLifetime = Duration(minutes: 1);

  static const _timeout = Duration(seconds: 10);

  /// Bounds what a list written by a stranger can make the app contact.
  static const _maxServers = 10;

  /// What [read] makes of the file at [url]. A [read] that throws counts as a
  /// broken URL.
  ///
  /// Throws the error of [url] itself when no server has the file.
  Future<T> load<T>(
    String url, {
    required String? author,
    required Future<T> Function(Uint8List bytes) read,
  }) async {
    try {
      return await read(await _download(Uri.parse(url)));
    } catch (_) {
      final sha256 = sha256FromBlobUrl(url);
      if (sha256 == null || author == null || author.isEmpty) rethrow;

      final missedAt = _misses[(author, sha256)];
      if (missedAt != null &&
          DateTime.now().difference(missedAt) < _missLifetime) {
        rethrow;
      }

      final bytes = await _find(
        sha256,
        author,
        failedAuthority: Uri.parse(url).authority,
      );
      if (bytes == null) {
        _misses[(author, sha256)] = DateTime.now();
        rethrow;
      }
      return read(bytes);
    }
  }

  void dispose() => _client.close();

  Future<Uint8List?> _find(
    String sha256,
    String author, {
    required String failedAuthority,
  }) async {
    final asked = {failedAuthority};
    var hasList = false;
    for (final serversOf in [
      _cachedServers,
      _publishedServers,
      (_) async =>
          hasList ? const <String>[] : NostrConfig.recommendedBlossomServers,
    ]) {
      final servers = await serversOf(author);
      hasList = hasList || servers.isNotEmpty;
      for (final server in servers) {
        if (!isValidBlossomUrl(server)) continue;
        final uri = Uri.parse(
          '${server.replaceFirst(RegExp(r'/$'), '')}/$sha256',
        );
        if (!asked.add(uri.authority)) continue;
        try {
          final bytes = await _download(uri);
          if (crypto.sha256.convert(bytes).toString() == sha256) return bytes;
        } catch (_) {
          // The next server may have it.
        }
      }
    }
    return null;
  }

  Future<List<String>> _cachedServers(String author) async {
    try {
      return _newestList(
        await GetIt.I<Ndk>().config.cache.loadEvents(
          pubKeys: [author],
          kinds: [blossomServerListKind],
        ),
      );
    } catch (_) {
      return const [];
    }
  }

  Future<List<String>> _publishedServers(String author) async {
    try {
      final response = GetIt.I<Ndk>().requests.query(
        name: 'author-blossom-servers',
        filter: Filter(
          kinds: [blossomServerListKind],
          authors: [author],
          limit: 1,
        ),
        explicitRelays: await GetIt.I<MetadataService>().writeRelaysOf(author),
        timeout: const Duration(seconds: 5),
        cacheRead: false,
      );
      return _newestList(await response.future);
    } catch (_) {
      return const [];
    }
  }

  static List<String> _newestList(List<Nip01Event> events) {
    if (events.isEmpty) return const [];
    final newest = events.reduce((a, b) => a.createdAt >= b.createdAt ? a : b);
    return [
      for (final tag in newest.tags)
        if (tag.length > 1 && tag[0] == 'server') tag[1],
    ].take(_maxServers).toList();
  }

  Future<Uint8List> _download(Uri uri) async {
    final response = await _client
        .send(http.Request('GET', uri))
        .timeout(_timeout);
    // Between two chunks, so a slow connection can still load a large file.
    final body = http.ByteStream(response.stream.timeout(_timeout));
    if (response.statusCode != 200) {
      await body.listen(null).cancel();
      throw http.ClientException('HTTP ${response.statusCode}', uri);
    }
    return body.toBytes();
  }
}
