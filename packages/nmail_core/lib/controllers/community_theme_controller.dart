import 'dart:async';
import 'dart:convert';

import 'package:broadcast_queue_shim_for_ndk/broadcast_queue_shim_for_ndk.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:ndk/ndk.dart';

import 'package:nmail_core/config/nostr_config.dart';
import 'package:nmail_core/controllers/backgrounds_controller.dart';
import 'package:nmail_core/controllers/community_themes_controller.dart';
import 'package:nmail_core/controllers/settings_controller.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/models/background_preset.dart';
import 'package:nmail_core/models/community_theme.dart';
import 'package:nmail_core/services/nostr_mail_service.dart';
import 'package:nmail_core/utils/toast_helper.dart';

class CommunityThemeController extends ChangeNotifier {
  CommunityThemeController({
    required this.pubkey,
    required this.identifier,
    this.relays = const [],
  }) {
    _settings.communityTheme.addListener(notifyListeners);
    theme = _browser?.themes.firstWhereOrNull(
      (theme) => theme.address == address,
    );
    if (theme == null) load();
    if (_browser == null) _readFollows();
  }

  final String pubkey;
  final String identifier;

  /// Hints of the link that opened the theme.
  final List<String> relays;

  CommunityTheme? theme;
  bool isLoading = false;
  bool isApplying = false;
  bool isMuting = false;

  /// The text copied in the last two seconds.
  String? copied;

  bool _revealed = false;

  /// Read when the theme opens from a link, not from the themes page.
  var _follows = <String>{};

  bool _isDisposed = false;

  SettingsController get _settings => GetIt.I<SettingsController>();

  String get address => '${CommunityTheme.kind}:$pubkey:$identifier';

  bool get isApplied => _settings.communityTheme.value == address;

  /// Registered when the theme opens from the themes page.
  CommunityThemesController? get _browser =>
      GetIt.I.isRegistered<CommunityThemesController>()
      ? GetIt.I<CommunityThemesController>()
      : null;

  bool get isHidden {
    final theme = this.theme;
    if (theme == null) return false;
    return _browser?.isHidden(theme) ??
        (!_revealed && CommunityThemesController.startsHidden(theme, _follows));
  }

  /// Shown past its warning, so it can hide again.
  bool get isRevealed {
    final theme = this.theme;
    if (theme == null) return false;
    return _browser?.isRevealed(theme) ??
        (_revealed && CommunityThemesController.startsHidden(theme, _follows));
  }

  @override
  void dispose() {
    _isDisposed = true;
    _settings.communityTheme.removeListener(notifyListeners);
    super.dispose();
  }

  void reveal() {
    _revealed = true;
    if (theme case final theme?) _browser?.reveal(theme);
    notifyListeners();
  }

  void hide() {
    _revealed = false;
    if (theme case final theme?) _browser?.hide(theme);
    notifyListeners();
  }

  Future<void> _readFollows() async {
    final follows = await CommunityThemesController.readFollows();
    if (_isDisposed) return;
    _follows = follows;
    notifyListeners();
  }

  Future<void> load() async {
    isLoading = true;
    notifyListeners();
    final ndk = GetIt.I<Ndk>();
    try {
      final cached = await ndk.config.cache
          .loadEvents(pubKeys: [pubkey], kinds: [CommunityTheme.kind])
          .catchError((_) => <Nip01Event>[]);
      if (_isDisposed) return;
      _show(cached);

      final fetched = await ndk.requests
          .query(
            name: 'community-theme',
            filter: Filter(
              kinds: [CommunityTheme.kind],
              authors: [pubkey],
              dTags: [identifier],
            ),
            explicitRelays: {...NostrConfig.communityThemeRelays, ...relays},
            timeout: const Duration(seconds: 10),
            cacheRead: false,
          )
          .future;
      if (_isDisposed) return;
      _show([...cached, ...fetched]);
    } catch (_) {
      // A cached version stays on screen.
    } finally {
      if (!_isDisposed) {
        isLoading = false;
        notifyListeners();
      }
    }
  }

  Future<void> apply(BuildContext context) async {
    final theme = this.theme;
    if (theme == null || isApplying) return;
    final l = AppLocalizations.of(context);
    isApplying = true;
    notifyListeners();

    try {
      final imageUrl = theme.backgroundImageUrl;
      final background = imageUrl != null
          ? await GetIt.I<BackgroundsController>().downloadToGallery(
              imageUrl,
              author: theme.pubkey,
              tiled: theme.backgroundImageTiled,
            )
          : BackgroundPreset.systemColorStorageValue;
      await _settings.applyCommunityTheme(theme, background: background);
    } catch (_) {
      if (context.mounted) {
        ToastHelper.error(context, l.communityThemesImageError);
      }
    } finally {
      if (!_isDisposed) {
        isApplying = false;
        notifyListeners();
      }
    }
  }

  /// Adds the author to the private part of the NIP-51 mute list.
  ///
  /// Throws when no relay answers or the signer fails, so a list it could not
  /// read is never replaced by an old copy or an empty one.
  Future<void> muteAuthor() async {
    isMuting = true;
    notifyListeners();
    try {
      final ndk = GetIt.I<Ndk>();
      final account = ndk.accounts.getLoggedAccount()!;
      final outbox = await GetIt.I<NostrMailService>().getOutboxRelays();
      if (outbox.isEmpty) {
        throw StateError('No outbox relay to read the mute list from');
      }
      final response = ndk.requests.query(
        name: 'mute-list',
        filter: Filter(
          kinds: [Nip51List.kMute],
          authors: [account.pubkey],
          limit: 1,
        ),
        explicitRelays: outbox,
        timeout: const Duration(seconds: 5),
        cacheRead: false,
      );
      final fetched = await response.future;
      final outcomes = await response.relayOutcomesDone;
      if (!outcomes.values.any(
        (outcome) => outcome.status == RelayRequestStatus.eose,
      )) {
        throw StateError('No relay answered the mute list query');
      }
      final cached = await ndk.config.cache.loadEvents(
        pubKeys: [account.pubkey],
        kinds: [Nip51List.kMute],
      );
      final current = ([
        ...fetched,
        ...cached,
      ]..sort((a, b) => b.createdAt.compareTo(a.createdAt))).firstOrNull;

      final content = current?.content ?? '';
      // Lists written before NIP-44.
      final isNip04 = content.contains('?iv=');
      // The same plaintext ndk.lists keeps, so a version the themes page
      // already read never asks the signer.
      final decrypted = content.isEmpty
          ? '[]'
          : await ndk.decryptedEventPayloads.loadOrDecrypt(
              event: current!,
              viewerPubKey: account.pubkey,
              scheme: isNip04
                  ? DecryptedPayloadScheme.nip04
                  : DecryptedPayloadScheme.nip44,
              decrypt: () => isNip04
                  // ignore: deprecated_member_use
                  ? account.signer.decrypt(content, account.pubkey)
                  : account.signer.decryptNip44(
                      ciphertext: content,
                      senderPubKey: account.pubkey,
                    ),
            );
      final privateTags = jsonDecode(decrypted!) as List<dynamic>;
      final publicTags = current?.tags ?? [];
      final alreadyMuted = [...publicTags, ...privateTags].any(
        (tag) =>
            tag is List &&
            tag.length > 1 &&
            tag[0] == Nip51List.kPubkey &&
            tag[1] == pubkey,
      );

      if (!alreadyMuted) {
        final plaintext = jsonEncode([
          ...privateTags,
          [Nip51List.kPubkey, pubkey],
        ]);
        final unsigned = Nip01Event(
          pubKey: account.pubkey,
          kind: Nip51List.kMute,
          tags: publicTags,
          content: (await account.signer.encryptNip44(
            plaintext: plaintext,
            recipientPubKey: account.pubkey,
          ))!,
        );
        final signed = await account.signer.sign(unsigned);
        await ndk.config.cache.saveEvent(signed);
        // Reading back the version just written then never asks the signer.
        await ndk.decryptedEventPayloads.loadOrDecrypt(
          event: signed,
          viewerPubKey: account.pubkey,
          scheme: DecryptedPayloadScheme.nip44,
          decrypt: () async => plaintext,
        );
        await GetIt.I<OfflineBroadcast>().broadcast(
          signed,
          relaySet: UrlSet.outbox(account.pubkey),
          pubkey: account.pubkey,
        );
      }

      _browser?.hideAuthor(pubkey);
    } finally {
      if (!_isDisposed) {
        isMuting = false;
        notifyListeners();
      }
    }
  }

  void copy(String text) {
    Clipboard.setData(ClipboardData(text: text));
    copied = text;
    notifyListeners();
    Future.delayed(const Duration(seconds: 2), () {
      if (_isDisposed || copied != text) return;
      copied = null;
      notifyListeners();
    });
  }

  void _show(List<Nip01Event> events) {
    final latest = CommunityTheme.latest(
      events,
    ).firstWhereOrNull((theme) => theme.address == address);
    if (latest == null) return;
    theme = latest;
    notifyListeners();
  }
}
