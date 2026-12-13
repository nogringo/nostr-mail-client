import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:ndk/ndk.dart';
import 'package:nmail_core/controllers/signer_requests_controller.dart';
import 'package:nmail_core/models/signer_request_action.dart';

import '../helpers/fake_event_signer.dart';

class _PendingSigner extends FakeEventSigner {
  _PendingSigner(this.pubkey, [List<PendingSignerRequest> pending = const []])
    : _pending = [...pending];

  final String pubkey;
  final List<PendingSignerRequest> _pending;
  final _changes = StreamController<List<PendingSignerRequest>>.broadcast();

  void add(PendingSignerRequest request) {
    _pending.add(request);
    _changes.add(List.of(_pending));
  }

  @override
  String getPublicKey() => pubkey;

  @override
  List<PendingSignerRequest> get pendingRequests => List.of(_pending);

  @override
  Stream<List<PendingSignerRequest>> get pendingRequestsStream =>
      _changes.stream;

  @override
  bool cancelRequest(String requestId) {
    final before = _pending.length;
    _pending.removeWhere((request) => request.id == requestId);
    if (_pending.length == before) return false;
    _changes.add(List.of(_pending));
    return true;
  }
}

PendingSignerRequest _request(String id, SignerMethod method) =>
    PendingSignerRequest(
      id: id,
      method: method,
      createdAt: DateTime(2026),
      signerPubkey: 'a' * 64,
    );

Future<void> _settle() => Future<void>.delayed(Duration.zero);

void main() {
  late Ndk ndk;
  late SignerRequestsController controller;

  setUp(() {
    ndk = Ndk(
      NdkConfig(
        cache: MemCacheManager(),
        eventVerifier: Bip340EventVerifier(useIsolate: false),
        bootstrapRelays: const [],
        logLevel: LogLevel.off,
      ),
    );
    GetIt.I.registerSingleton<Ndk>(ndk);
  });

  tearDown(() async {
    controller.dispose();
    await GetIt.I.reset();
    await ndk.destroy();
  });

  test('starts from the requests already waiting', () {
    ndk.accounts.loginExternalSigner(
      signer: _PendingSigner('a' * 64, [_request('1', SignerMethod.signEvent)]),
    );

    controller = SignerRequestsController();

    expect(controller.count, 1);
  });

  test('groups NIP-04 and NIP-44 under one action', () async {
    final signer = _PendingSigner('a' * 64);
    ndk.accounts.loginExternalSigner(signer: signer);
    controller = SignerRequestsController();

    signer
      ..add(_request('1', SignerMethod.nip44Decrypt))
      ..add(_request('2', SignerMethod.nip04Decrypt))
      ..add(_request('3', SignerMethod.signEvent));
    await _settle();

    expect(controller.countsByAction, {
      SignerRequestAction.sign: 1,
      SignerRequestAction.decrypt: 2,
    });
  });

  test('cancels only the requests of the given action', () async {
    final signer = _PendingSigner('a' * 64, [
      _request('1', SignerMethod.nip44Decrypt),
      _request('2', SignerMethod.nip44Decrypt),
      _request('3', SignerMethod.signEvent),
    ]);
    ndk.accounts.loginExternalSigner(signer: signer);
    controller = SignerRequestsController();

    controller.cancel(SignerRequestAction.decrypt);
    await _settle();

    expect(controller.countsByAction, {SignerRequestAction.sign: 1});
  });

  test('follows the account that gets logged in', () async {
    ndk.accounts.loginExternalSigner(
      signer: _PendingSigner('a' * 64, [_request('1', SignerMethod.signEvent)]),
    );
    final other = _PendingSigner('b' * 64);
    ndk.accounts.loginExternalSigner(signer: other);
    ndk.accounts.switchAccount(pubkey: 'a' * 64);
    controller = SignerRequestsController();

    ndk.accounts.switchAccount(pubkey: 'b' * 64);
    await _settle();
    expect(controller.count, 0);

    other.add(_request('2', SignerMethod.nip44Encrypt));
    await _settle();
    expect(controller.countsByAction, {SignerRequestAction.encrypt: 1});
  });
}
