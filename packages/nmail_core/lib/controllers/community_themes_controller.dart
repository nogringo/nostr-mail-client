import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:ndk/ndk.dart';

import 'package:nmail_core/config/nostr_config.dart';
import 'package:nmail_core/controllers/community_theme_report_controller.dart';
import 'package:nmail_core/controllers/settings_controller.dart';
import 'package:nmail_core/models/community_theme.dart';
import 'package:nmail_core/models/theme_color_family.dart';
import 'package:nmail_core/services/nostr_mail_service.dart';

class CommunityThemesController extends ChangeNotifier {
  CommunityThemesController() {
    searchController.addListener(_onSearchChanged);
    load();
  }

  List<CommunityTheme> themes = [];
  bool isLoading = false;

  /// Null shows every theme.
  Brightness? get brightness => _brightness;
  set brightness(Brightness? value) {
    _brightness = value;
    notifyListeners();
  }

  /// Null shows every color.
  ThemeColorFamily? get colorFamily => _colorFamily;
  set colorFamily(ThemeColorFamily? value) {
    _colorFamily = value;
    notifyListeners();
  }

  /// Null shows themes with and without a background image.
  bool? get hasImage => _hasImage;
  set hasImage(bool? value) {
    _hasImage = value;
    notifyListeners();
  }

  Brightness? _brightness;
  ThemeColorFamily? _colorFamily;
  bool? _hasImage;

  final searchController = TextEditingController();
  String query = '';

  /// Authors the user muted (NIP-51 kind 10000), in this client or another.
  var _muted = <String>{};

  /// Addresses in the user's NIP-56 reports, so every version stays hidden.
  var _reportedThemes = <String>{};

  /// Authors the user reported as a person, not only for one post.
  var _reportedAuthors = <String>{};

  /// Authors the user follows (NIP-02), whose images show without a tap.
  var _follows = <String>{};

  /// Addresses of the themes shown past their warning.
  final _revealed = <String>{};

  bool _isDisposed = false;

  bool isHidden(CommunityTheme theme) =>
      !_revealed.contains(theme.address) && startsHidden(theme, _follows);

  /// Shown past its warning, so it can hide again.
  bool isRevealed(CommunityTheme theme) =>
      _revealed.contains(theme.address) && startsHidden(theme, _follows);

  /// An image by someone the user does not follow, shown or not.
  bool hasUnfollowedImage(CommunityTheme theme) =>
      theme.contentWarning == null && startsHidden(theme, _follows);

  /// Behind a warning when it has a content warning, or an image by someone
  /// the user does not follow, unless it is the user's own or applied.
  static bool startsHidden(CommunityTheme theme, Set<String> follows) =>
      (theme.contentWarning != null ||
          (theme.backgroundImageUrl != null &&
              !follows.contains(theme.pubkey))) &&
      theme.pubkey != GetIt.I<Ndk>().accounts.getPublicKey() &&
      theme.address != GetIt.I<SettingsController>().communityTheme.value;

  /// Reads the cache only, so cached themes do not wait on relays.
  static Future<Set<String>> readFollows() async {
    final ndk = GetIt.I<Ndk>();
    final pubkey = ndk.accounts.getPublicKey();
    if (pubkey == null) return {};
    try {
      final list = await ndk.config.cache.loadContactList(pubkey);
      return {...?list?.contacts};
    } catch (_) {
      return {};
    }
  }

  void reveal(CommunityTheme theme) {
    _revealed.add(theme.address);
    notifyListeners();
  }

  void hide(CommunityTheme theme) {
    _revealed.remove(theme.address);
    notifyListeners();
  }

  /// A theme loaded afterwards still starts hidden.
  void showUnfollowedImages() {
    _revealed.addAll(_unfollowedImageAddresses);
    notifyListeners();
  }

  void hideUnfollowedImages() {
    _revealed.removeAll(_unfollowedImageAddresses);
    notifyListeners();
  }

  Iterable<String> get _unfollowedImageAddresses =>
      themes.where(hasUnfollowedImage).map((theme) => theme.address);

  /// [filterByImage] is false where backgrounds are never shown.
  List<CommunityTheme> visibleThemes({required bool filterByImage}) {
    final hasImage = filterByImage ? _hasImage : null;
    return themes
        .where(
          (theme) =>
              (_brightness == null || theme.brightness == _brightness) &&
              (_colorFamily == null || theme.colorFamily == _colorFamily) &&
              (hasImage == null ||
                  (theme.backgroundImageUrl != null) == hasImage) &&
              theme.matches(query),
        )
        .toList();
  }

  @override
  void dispose() {
    _isDisposed = true;
    searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    final query = searchController.text.trim();
    if (query == this.query) return;
    this.query = query;
    notifyListeners();
  }

  Future<void> load() async {
    isLoading = true;
    notifyListeners();
    final ndk = GetIt.I<Ndk>();
    try {
      await _readMuted(ndk);
      await _readReports(ndk);
      _follows = await readFollows();
      final cached = await ndk.config.cache
          .loadEvents(kinds: [CommunityTheme.kind])
          .catchError((_) => <Nip01Event>[]);
      if (_isDisposed) return;
      if (cached.isNotEmpty) _show(cached);

      final listsRefresh = _refreshLists(ndk);
      final fetched = await ndk.requests
          .query(
            name: 'community-themes',
            filter: Filter(kinds: [CommunityTheme.kind], limit: 500),
            explicitRelays: NostrConfig.communityThemeRelays,
            timeout: const Duration(seconds: 10),
            paginate: true,
            // Cached events would set where each relay's next page starts.
            cacheRead: false,
          )
          .future;
      await listsRefresh;
      if (_isDisposed) return;
      _show([...cached, ...fetched]);
    } catch (_) {
      // The cached themes stay on screen.
    } finally {
      if (!_isDisposed) {
        isLoading = false;
        notifyListeners();
      }
    }
  }

  /// Puts the user's new theme first, with no filter or search hiding it.
  void showPublished(CommunityTheme theme) {
    _brightness = null;
    _colorFamily = null;
    _hasImage = null;
    searchController.clear();
    themes.insert(0, theme);
    notifyListeners();
  }

  /// A copy by someone else that this author's theme hid shows on next load.
  void hideAuthor(String pubkey) {
    _muted = {..._muted, pubkey};
    themes.removeWhere((theme) => theme.pubkey == pubkey);
    notifyListeners();
  }

  void hideReported(CommunityTheme theme, {required bool author}) {
    _reportedThemes = {..._reportedThemes, theme.address};
    if (author) _reportedAuthors = {..._reportedAuthors, theme.pubkey};
    themes.removeWhere(_isReported);
    notifyListeners();
  }

  bool _isReported(CommunityTheme theme) =>
      _reportedThemes.contains(theme.address) ||
      _reportedAuthors.contains(theme.pubkey);

  /// Reads the cache only, so cached themes do not wait on relays.
  Future<void> _readReports(Ndk ndk) async {
    final pubkey = ndk.accounts.getPublicKey();
    if (pubkey == null) return;
    try {
      final reports = await ndk.config.cache.loadEvents(
        pubKeys: [pubkey],
        kinds: [CommunityThemeReportController.kind],
      );
      final tags = reports.expand((report) => report.tags).toList();
      _reportedThemes = {
        for (final tag in tags)
          if (tag.length > 1 && tag[0] == 'a') tag[1],
      };
      _reportedAuthors = {
        for (final tag in tags)
          if (tag.length > 2 && tag[0] == 'p' && tag[2].isNotEmpty) tag[1],
      };
    } catch (_) {
      // Themes still load without the reports.
    }
  }

  /// Reads the cache only, so cached themes do not wait on relays.
  Future<void> _readMuted(Ndk ndk) async {
    final pubkey = ndk.accounts.getPublicKey();
    if (pubkey == null) return;
    try {
      final cached = await ndk.config.cache.loadEvents(
        pubKeys: [pubkey],
        kinds: [Nip51List.kMute],
      );
      if (cached.isEmpty) return;
      // Reads the same cache, and remembers the decrypted private part.
      final list = await ndk.lists.getSingleNip51List(Nip51List.kMute);
      _muted = {...?list?.pubKeys.map((element) => element.value)};
    } catch (_) {
      // Themes still load without the list.
    }
  }

  /// Refreshes the mute and follow lists and the user's reports.
  Future<void> _refreshLists(Ndk ndk) async {
    final pubkey = ndk.accounts.getPublicKey();
    if (pubkey == null) return;
    final outbox = await GetIt.I<NostrMailService>().getOutboxRelays();
    if (outbox.isNotEmpty) {
      try {
        // The query writes to the cache [_readMuted], [_readReports] and
        // [readFollows] read. Relays keep one event per replaceable kind.
        await ndk.requests
            .query(
              name: 'mute-and-follow-lists-and-reports',
              filter: Filter(
                kinds: [
                  Nip51List.kMute,
                  ContactList.kKind,
                  CommunityThemeReportController.kind,
                ],
                authors: [pubkey],
              ),
              explicitRelays: outbox,
              timeout: const Duration(seconds: 5),
              cacheRead: false,
            )
            .future;
      } catch (_) {
        // The cached lists stay in use.
      }
    }
    await _readMuted(ndk);
    await _readReports(ndk);
    _follows = await readFollows();
  }

  void _show(List<Nip01Event> events) {
    // Before dropping copies, so a copy by someone else is kept.
    final unmuted = events.where((event) => !_muted.contains(event.pubKey));
    // After dropping copies, so a copy of a reported theme stays hidden.
    themes = CommunityTheme.withoutCopies(
      CommunityTheme.latest(unmuted.toList()),
    ).where((theme) => !_isReported(theme)).toList();
    notifyListeners();
  }
}
