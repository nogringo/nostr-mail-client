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

PendingSignerRequest _request(
  String id,
  SignerMethod method, {
  DateTime? createdAt,
}) => PendingSignerRequest(
  id: id,
  method: method,
  createdAt: createdAt ?? DateTime(2026),
  signerPubkey: 'a' * 64,
);

PendingSignerRequest _freshRequest(String id) =>
    _request(id, SignerMethod.signEvent, createdAt: DateTime.now());

Future<void> _settle() => Future<void>.delayed(Duration.zero);

const _overdueAfter = Duration(milliseconds: 100);

Future<void> _passOverdueDelay() =>
    Future<void>.delayed(_overdueAfter + const Duration(milliseconds: 50));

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

  test('is overdue at once for a request that already waited', () {
    ndk.accounts.loginExternalSigner(
      signer: _PendingSigner('a' * 64, [_request('1', SignerMethod.signEvent)]),
    );

    controller = SignerRequestsController(overdueAfter: _overdueAfter);

    expect(controller.isOverdue, isTrue);
  });

  test('becomes overdue once a new request has waited the delay', () async {
    final signer = _PendingSigner('a' * 64);
    ndk.accounts.loginExternalSigner(signer: signer);
    controller = SignerRequestsController(overdueAfter: _overdueAfter);

    signer.add(_freshRequest('1'));
    await _settle();
    expect(controller.count, 1);
    expect(controller.isOverdue, isFalse);

    await _passOverdueDelay();
    expect(controller.isOverdue, isTrue);
  });

  test('never becomes overdue for a request answered in time', () async {
    final signer = _PendingSigner('a' * 64);
    ndk.accounts.loginExternalSigner(signer: signer);
    controller = SignerRequestsController(overdueAfter: _overdueAfter);
    var wasOverdue = false;
    controller.addListener(() => wasOverdue |= controller.isOverdue);

    signer.add(_freshRequest('1'));
    await _settle();
    signer.cancelRequest('1');
    await _passOverdueDelay();

    expect(wasOverdue, isFalse);
  });

  test('stays overdue until no request is left', () async {
    final signer = _PendingSigner('a' * 64, [
      _request('1', SignerMethod.signEvent),
    ]);
    ndk.accounts.loginExternalSigner(signer: signer);
    controller = SignerRequestsController(overdueAfter: _overdueAfter);

    signer.add(_freshRequest('2'));
    signer.cancelRequest('1');
    await _settle();
    expect(controller.isOverdue, isTrue);

    signer.cancelRequest('2');
    await _settle();
    expect(controller.isOverdue, isFalse);
  });
}
