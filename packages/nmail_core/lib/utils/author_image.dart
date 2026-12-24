import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';
import 'package:get_it/get_it.dart';

import 'package:nmail_core/services/author_blob_service.dart';

/// The image at [url], or its copy on another Blossom server of [author], the
/// pubkey of the event that links it.
class AuthorImage extends ImageProvider<AuthorImage> {
  const AuthorImage(this.url, {required this.author});

  final String url;
  final String author;

  @override
  Future<AuthorImage> obtainKey(ImageConfiguration configuration) {
    return SynchronousFuture<AuthorImage>(this);
  }

  @override
  ImageStreamCompleter loadImage(AuthorImage key, ImageDecoderCallback decode) {
    return MultiFrameImageStreamCompleter(
      codec: _loadAsync(key, decode),
      scale: 1,
      debugLabel: 'AuthorImage(${key.url})',
    );
  }

  Future<ui.Codec> _loadAsync(
    AuthorImage key,
    ImageDecoderCallback decode,
  ) async {
    try {
      return await GetIt.I<AuthorBlobService>().load(
        key.url,
        author: key.author,
        read: (bytes) async =>
            decode(await ui.ImmutableBuffer.fromUint8List(bytes)),
      );
    } catch (_) {
      // The image cache would keep the failure. The microtask lets it track the
      // key first, as in NetworkImage.
      scheduleMicrotask(() => PaintingBinding.instance.imageCache.evict(key));
      rethrow;
    }
  }

  @override
  bool operator ==(Object other) =>
      other is AuthorImage && other.url == url && other.author == author;

  @override
  int get hashCode => Object.hash(url, author);
}
