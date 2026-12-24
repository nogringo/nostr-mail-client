import 'package:broadcast_queue_shim_for_ndk/broadcast_queue_shim_for_ndk.dart';
import 'package:ndk/ndk.dart';

/// Sends nothing: keeps the relays each kind would go to, as the queue resolves
/// them from NDK's cache when no indexer knows the account yet.
class RecordingBroadcast implements OfflineBroadcast {
  RecordingBroadcast(this._ndk);

  final Ndk _ndk;
  final relaysByKind = <int, List<String>>{};

  @override
  Future<QueuedBroadcast> broadcast(
    Nip01Event event, {
    required UrlSet relaySet,
    String? pubkey,
  }) async {
    final resolution = await resolveUrlSet(
      relaySet,
      ndkUrlListFn(_ndk, offline: true),
    );
    relaysByKind[event.kind] = switch (resolution) {
      UrlsResolved(:final urls) => urls,
      UrlsUnavailable() => const [],
    };
    return _Queued();
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Queued implements QueuedBroadcast {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
