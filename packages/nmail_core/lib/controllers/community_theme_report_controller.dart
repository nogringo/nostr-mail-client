import 'package:broadcast_queue_shim_for_ndk/broadcast_queue_shim_for_ndk.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:ndk/ndk.dart';

import 'package:nmail_core/config/nostr_config.dart';
import 'package:nmail_core/controllers/community_themes_controller.dart';
import 'package:nmail_core/models/community_theme.dart';

/// The NIP-56 report types a theme can deserve, named as the spec spells them.
enum ThemeReportReason { nudity, profanity, illegal, spam, other }

/// Publishes a NIP-56 report of a community theme.
class CommunityThemeReportController extends ChangeNotifier {
  CommunityThemeReportController({required this.theme});

  static const kind = 1984;

  final CommunityTheme theme;

  ThemeReportReason? _reason;
  bool _reportsAuthor = false;
  bool isReporting = false;
  bool _isDisposed = false;

  ThemeReportReason? get reason => _reason;
  set reason(ThemeReportReason? value) {
    _reason = value;
    notifyListeners();
  }

  bool get reportsAuthor => _reportsAuthor;
  set reportsAuthor(bool value) {
    _reportsAuthor = value;
    notifyListeners();
  }

  @override
  void dispose() {
    _isDisposed = true;
    super.dispose();
  }

  Future<void> report() async {
    final reason = _reason;
    if (reason == null || isReporting) return;
    isReporting = true;
    notifyListeners();
    try {
      final ndk = GetIt.I<Ndk>();
      final account = ndk.accounts.getLoggedAccount()!;
      final signed = await account.signer.sign(
        Nip01Event(
          pubKey: account.pubkey,
          kind: kind,
          tags: [
            ['e', theme.id, reason.name],
            // Not in NIP-56: lets a reader follow the report to later versions.
            ['a', theme.address],
            ['p', theme.pubkey, if (_reportsAuthor) reason.name],
          ],
          content: '',
        ),
      );
      // The themes page reads it back from the cache to hide the theme.
      await ndk.config.cache.saveEvent(signed);
      // Theme relays for their moderators, the outbox for the user's followers.
      await GetIt.I<OfflineBroadcast>().broadcast(
        signed,
        relaySet: UrlSet.union([
          UrlSet.explicit(NostrConfig.communityThemeRelays),
          UrlSet.outbox(account.pubkey),
        ]),
        pubkey: account.pubkey,
      );
      if (GetIt.I.isRegistered<CommunityThemesController>()) {
        GetIt.I<CommunityThemesController>().hideReported(
          theme,
          author: _reportsAuthor,
        );
      }
    } finally {
      if (!_isDisposed) {
        isReporting = false;
        notifyListeners();
      }
    }
  }
}
