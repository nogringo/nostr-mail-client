import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:ndk/ndk.dart';

import 'package:nmail_core/controllers/auth_controller.dart';
import 'package:nmail_core/models/account_signer_kind.dart';
import 'package:nmail_core/models/signer_request_action.dart';

/// Requests the logged account's external signer has not answered yet.
class SignerRequestsController extends ChangeNotifier {
  SignerRequestsController({this.overdueAfter = const Duration(seconds: 2)}) {
    _follow(_ndk.accounts.getLoggedAccount());
    _authSubscription = _ndk.accounts.authStateChanges.listen(_follow);
  }

  Ndk get _ndk => GetIt.I<Ndk>();

  StreamSubscription<Account?>? _authSubscription;
  StreamSubscription<List<PendingSignerRequest>>? _requestsSubscription;
  Timer? _overdueTimer;
  Account? _account;

  /// A signer that answers on its own does so well within this.
  final Duration overdueAfter;

  List<PendingSignerRequest> requests = const [];

  /// Whether a request has waited past [overdueAfter]. Stays true until none
  /// is left, so a queue the signer works through does not blink.
  bool isOverdue = false;

  int get count => requests.length;

  AccountSignerKind get signerKind {
    final account = _account;
    if (account == null) return AccountSignerKind.external;
    return GetIt.I<AuthController>().signerKindOf(account.pubkey);
  }

  /// How many requests wait for each action, in [SignerRequestAction] order.
  Map<SignerRequestAction, int> get countsByAction {
    final counts = <SignerRequestAction, int>{};
    for (final action in SignerRequestAction.values) {
      final count = requests
          .where((request) => SignerRequestAction.of(request.method) == action)
          .length;
      if (count > 0) counts[action] = count;
    }
    return counts;
  }

  void cancel(SignerRequestAction action) {
    for (final request in requests) {
      if (SignerRequestAction.of(request.method) == action) {
        _account?.cancelRequest(request.id);
      }
    }
  }

  void _follow(Account? account) {
    _requestsSubscription?.cancel();
    if (account?.pubkey != _account?.pubkey) isOverdue = false;
    _account = account;
    // The stream only reports changes, so start from what is already waiting.
    _update(account?.pendingRequests ?? const []);
    _requestsSubscription = account?.pendingRequestsStream.listen(_update);
  }

  void _update(List<PendingSignerRequest> pending) {
    requests = pending;
    _overdueTimer?.cancel();
    if (pending.isEmpty) {
      isOverdue = false;
    } else if (!isOverdue) {
      final oldest = pending
          .map((request) => request.createdAt)
          .reduce((a, b) => a.isBefore(b) ? a : b);
      final wait = oldest.add(overdueAfter).difference(DateTime.now());
      if (wait > Duration.zero) {
        _overdueTimer = Timer(wait, () {
          isOverdue = true;
          notifyListeners();
        });
      } else {
        isOverdue = true;
      }
    }
    notifyListeners();
  }

  @override
  void dispose() {
    _authSubscription?.cancel();
    _requestsSubscription?.cancel();
    _overdueTimer?.cancel();
    super.dispose();
  }
}
