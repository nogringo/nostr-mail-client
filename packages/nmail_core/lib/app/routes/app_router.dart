import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:ndk/domain_layer/entities/naddr.dart';
import 'package:ndk/ndk.dart';
import 'package:nostr_address_book/nostr_address_book.dart';
import 'package:nostr_mail/nostr_mail.dart' hide Recipient;

import '../../controllers/about_controller.dart';
import '../../controllers/auth_controller.dart';
import '../../controllers/backgrounds_controller.dart';
import '../../controllers/blossom_servers_controller.dart';
import '../../controllers/bridges_controller.dart';
import '../../controllers/community_theme_controller.dart';
import '../../controllers/community_themes_controller.dart';
import '../../controllers/contacts_controller.dart';
import '../../controllers/dm_relays_controller.dart';
import '../../controllers/drafts_controller.dart';
import '../../controllers/identities_controller.dart';
import '../../controllers/inbox_controller.dart';
import '../../models/mailbox.dart';
import '../../controllers/nip65_relays_controller.dart';
import '../../controllers/private_relays_controller.dart';
import '../../controllers/profile_controller.dart';
import '../../controllers/scheduled_controller.dart';
import '../../controllers/signatures_controller.dart';
import 'package:nmail_core/models/address_book_contact_form.dart';
import 'package:nmail_core/models/community_theme.dart';
import 'package:nmail_core/models/compose_mode.dart';
import 'package:nmail_core/models/recipient.dart';
import 'package:nmail_core/services/storage_service.dart';
import 'package:nmail_core/utils/nostr_utils.dart';
import '../../views/account_deleted/account_deleted_view.dart';
import '../../views/accounts/accounts_view.dart';
import '../../views/auth/login_view.dart';
import '../../views/compose/compose_view.dart';
import '../../views/contacts/contacts_view.dart';
import '../../views/contacts/widgets/contact_form_page.dart';
import '../../views/drafts/drafts_view.dart';
import '../../views/email/email_controller.dart';
import '../../views/email/email_view.dart';
import '../../views/identity/create_identity_view.dart';
import '../../views/inbox/inbox_view.dart';
import '../../views/inbox/mailbox_shell.dart';
import '../../views/inbox/widgets/reading_pane_builder.dart';
import '../../views/inbox/widgets/reading_pane_empty.dart';
import '../../views/inbox/request_sender_view.dart';
import '../../views/nostr/profile_share_view.dart';
import '../../views/onboarding/onboarding_view.dart';
import '../../views/profile/confirm_discard_profile_changes.dart';
import '../../views/profile/profile_view.dart';
import '../../views/relay_setup/relay_setup_view.dart';
import '../../views/scheduled/scheduled_view.dart';
import '../../views/settings/about_settings_view.dart';
import '../../views/settings/backup_settings_view.dart';
import '../../views/settings/storage_settings_view.dart';
import '../../views/settings/appearance_settings_view.dart';
import '../../views/settings/community_theme_view.dart';
import '../../views/settings/community_themes_view.dart';
import '../../views/settings/confirm_discard_hosting_changes.dart';
import '../../views/settings/confirm_discard_identity_changes.dart';
import '../../views/settings/debug_tools_view.dart';
import '../../views/settings/hosting_settings_view.dart';
import '../../views/settings/identities_view.dart';
import '../../views/settings/mailboxes_settings_view.dart';
import '../../views/settings/messages_settings_view.dart';
import '../../views/settings/notifications_settings_view.dart';
import '../../views/settings/settings_view.dart';
import '../../views/settings/signatures_view.dart';
import '../../views/shared/auth_shell.dart';
import '../../views/shared/not_found_view.dart';
import '../../views/shared/window_caption_inset.dart';
import 'app_routes.dart';
import 'shell_back_observer.dart';

class AppRouter {
  AppRouter._();

  static final GlobalKey<NavigatorState> _rootNavigatorKey =
      GlobalKey<NavigatorState>();
  static final GlobalKey<NavigatorState> _shellNavigatorKey =
      GlobalKey<NavigatorState>();

  /// For [MaterialApp.onNavigationNotification].
  static final shellBackObserver = ShellBackObserver();

  /// For controllers, which have no `BuildContext` of their own to show
  /// toasts and dialogs.
  static BuildContext? get rootContext => _rootNavigatorKey.currentContext;

  /// The redirect re-runs when `isLoggedIn` or `needsRelayListSetup` flips,
  /// so gated routes bounce at once.
  static Listenable? _authNotifier;

  /// Must be called from `main()` *after* `AuthController` is registered.
  static GoRouter init() {
    final auth = GetIt.I<AuthController>();
    _authNotifier ??= Listenable.merge([
      auth.isLoggedIn,
      auth.needsRelayListSetup,
    ]);
    _registerOnce(InboxController.new);
    _registerOnce(ContactsController.new);
    return _router;
  }

  /// Global access for controllers that don't have a `BuildContext`
  /// (e.g. `AuthController` after login, `EmailController` after delete).
  /// In widgets, prefer `context.go` / `context.push`.
  static GoRouter get router => _router;

  /// Pop the current route if possible, otherwise fall back to `/inbox`.
  /// Used by controllers after destructive actions (delete, archive)
  /// when we don't know whether the user arrived via in-app navigation
  /// (canPop) or a cold-start deep link (cannot pop).
  static void popOrGoInbox() {
    if (_router.canPop()) {
      _router.pop();
    } else {
      _router.go(AppRoutes.inbox);
    }
  }

  static final GoRouter _router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: AppRoutes.inbox,
    refreshListenable: _authNotifier,
    redirect: _globalRedirect,
    errorBuilder: (_, _) => const WindowCaptionInset(child: NotFoundView()),
    routes: [
      // Public routes (outside shell)
      GoRoute(
        path: AppRoutes.login,
        builder: (_, _) => const WindowCaptionInset(child: LoginView()),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (_, _) => const WindowCaptionInset(child: OnboardingView()),
      ),
      GoRoute(
        path: AppRoutes.accountDeleted,
        builder: (_, state) => WindowCaptionInset(
          child: AccountDeletedView(
            requestId:
                state.uri.queryParameters[AppRoutes
                    .accountDeletedRequestParam] ??
                '',
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.relaySetup,
        builder: (_, _) => const WindowCaptionInset(child: RelaySetupView()),
      ),
      // Account management, outside the shell: full screen, and `add` nests so
      // that leaving it lands back on the list.
      GoRoute(
        path: AppRoutes.accounts,
        builder: (_, _) => const WindowCaptionInset(child: AccountsView()),
        routes: [
          GoRoute(
            path: 'add',
            builder: (_, _) => const WindowCaptionInset(
              child: LoginView(isAddingAccount: true),
            ),
          ),
        ],
      ),

      // Authenticated shell: holds DesktopShell (sidebar) on wide screens
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        observers: [shellBackObserver],
        builder: (_, _, child) => AuthShell(child: child),
        routes: [
          // Root path inside shell: send to inbox
          GoRoute(path: '/', redirect: (_, _) => AppRoutes.inbox),

          // Mailbox routes (URL drives InboxController.currentMailbox).
          // Each one nests `email/:id` so opening a message via
          // `context.go('/<mailbox>/email/<id>')` updates the URL AND
          // preserves a real back-stack to the mailbox.
          _mailboxRoute(AppRoutes.inbox, (_) => Mailbox.inbox),
          _mailboxRoute(
            AppRoutes.requests,
            (_) => Mailbox.requests,
            routes: [
              GoRoute(
                path: AppRoutes.requestSenderSegment,
                builder: (_, state) => RequestSenderView(
                  senderKey: state.pathParameters[AppRoutes.senderKeyParam]!,
                ),
                routes: [
                  GoRoute(
                    path: AppRoutes.emailSegment,
                    onExit: _leaveEmail,
                    builder: (_, state) {
                      final id = state.pathParameters['id']!;
                      _ensureEmailController(
                        id,
                        Mailbox.requests,
                        extra: state.extra,
                      );
                      return EmailView(key: ValueKey(id));
                    },
                  ),
                ],
              ),
            ],
          ),
          _mailboxRoute(AppRoutes.sent, (_) => Mailbox.sent),
          _mailboxRoute(AppRoutes.archive, (_) => Mailbox.archive),
          _mailboxRoute(AppRoutes.spam, (_) => Mailbox.spam),
          _mailboxRoute(AppRoutes.trash, (_) => Mailbox.trash),
          _mailboxRoute(
            AppRoutes.userFolder,
            (state) => FolderMailbox(state.pathParameters['folderId']!),
          ),
          _mailboxRoute(
            AppRoutes.label,
            (state) => TagMailbox(state.pathParameters['labelId']!),
          ),

          GoRoute(
            path: AppRoutes.contacts,
            builder: (_, _) => const ContactsView(),
          ),

          GoRoute(
            path: AppRoutes.scheduled,
            pageBuilder: (_, state) {
              _registerOnce(ScheduledController.new);
              return NoTransitionPage(
                key: state.pageKey,
                child: const ScheduledView(),
              );
            },
          ),

          GoRoute(
            path: AppRoutes.drafts,
            pageBuilder: (_, state) {
              _registerOnce(DraftsController.new);
              return NoTransitionPage(
                key: state.pageKey,
                child: const DraftsView(),
              );
            },
          ),

          // Contact form (create/edit). Full-screen route on mobile; the
          // desktop dialog path is handled imperatively by showContactForm.
          // The ContactFormController is owned by ContactFormPage's
          // ControllerBuilder, so no onExit cleanup is needed here.
          GoRoute(
            path: AppRoutes.contactForm,
            builder: (_, state) {
              final extra = state.extra is Map ? state.extra as Map : null;
              return ContactFormPage(
                contact: extra?['contact'] as AddressBookContact?,
                initialForm: extra?['initialForm'] as AddressBookContactForm?,
              );
            },
          ),

          // Compose
          // TODO: give the composer a URL (`/compose?draft=<id>` once its draft
          // is saved, as Gmail does), opened with `go()` instead of `push()`.
          GoRoute(
            path: AppRoutes.compose,
            builder: (_, state) {
              final extra = state.extra is Map ? state.extra as Map : null;
              return ComposeView(
                sourceEmail: extra?['email'] as Email?,
                sourceMode: extra?['mode'] as ComposeMode?,
                initialRecipient: extra?['recipient'] as Recipient?,
                editingScheduled: extra?['scheduledEmail'] as ScheduledEmail?,
                editingDraft: extra?['draft'] as Draft?,
              );
            },
          ),

          // Profile
          GoRoute(
            path: AppRoutes.profile,
            onExit: (context, _) async {
              if (!await confirmDiscardProfileChanges(context)) return false;
              GetIt.I.unregister<ProfileController>();
              return true;
            },
            builder: (_, _) {
              _registerOnce(ProfileController.new);
              return const ProfileView();
            },
          ),

          // Settings tree
          GoRoute(
            path: AppRoutes.settings,
            builder: (_, _) {
              // The root list shows how many identities the account has.
              _registerOnce(IdentitiesController.new);
              return const SettingsView();
            },
            routes: [
              GoRoute(
                path: 'appearance',
                builder: (_, _) {
                  _registerOnce(BackgroundsController.new);
                  return const AppearanceSettingsView();
                },
                routes: [
                  GoRoute(
                    path: 'themes',
                    onExit: (_, _) {
                      GetIt.I.unregister<CommunityThemesController>();
                      return true;
                    },
                    builder: (_, _) {
                      _registerOnce(BackgroundsController.new);
                      _ensureCommunityThemesController();
                      return const CommunityThemesView();
                    },
                    routes: [
                      GoRoute(
                        path: AppRoutes.communityThemeSegment,
                        builder: (_, state) =>
                            _communityThemeView(state.pathParameters),
                      ),
                    ],
                  ),
                ],
              ),
              GoRoute(
                path: 'identities',
                onExit: (context, _) => confirmDiscardIdentityChanges(context),
                builder: (_, _) {
                  _registerOnce(IdentitiesController.new);
                  return const IdentitiesView();
                },
                routes: [
                  GoRoute(
                    path: 'new',
                    builder: (_, _) => const CreateIdentityView(),
                  ),
                ],
              ),
              GoRoute(
                path: 'folders',
                builder: (_, _) => const MailboxesSettingsView(),
              ),
              GoRoute(
                path: 'messages',
                builder: (_, _) => const MessagesSettingsView(),
                routes: [
                  GoRoute(
                    path: 'signatures',
                    onExit: (_, _) {
                      GetIt.I.unregister<SignaturesController>();
                      return true;
                    },
                    builder: (_, _) {
                      _registerOnce(SignaturesController.new);
                      return const SignaturesView();
                    },
                  ),
                ],
              ),
              GoRoute(
                path: 'notifications',
                builder: (_, _) => const NotificationsSettingsView(),
              ),
              GoRoute(
                path: 'backup',
                builder: (_, _) => const BackupSettingsView(),
              ),
              GoRoute(
                path: 'storage',
                builder: (_, _) => const StorageSettingsView(),
              ),
              GoRoute(
                path: 'hosting',
                onExit: (context, _) async {
                  if (!await confirmDiscardHostingChanges(context)) {
                    return false;
                  }
                  _disposeHostingControllers();
                  return true;
                },
                builder: (_, _) {
                  _ensureHostingControllers();
                  return const HostingSettingsView();
                },
              ),
              GoRoute(
                path: 'debug-tools',
                builder: (_, _) => const DebugToolsView(),
              ),
              GoRoute(
                path: 'about',
                builder: (_, _) {
                  _registerOnce(AboutController.new);
                  return const AboutSettingsView();
                },
              ),
            ],
          ),

          // Backward compat: legacy /email/:hex links
          GoRoute(
            path: AppRoutes.emailLegacy,
            redirect: (_, state) {
              final id = state.pathParameters['id'];
              if (id == null) return AppRoutes.inbox;
              return '/$id';
            },
          ),

          // Root-level NIP-19 dispatcher (handles nevent, note, npub, nprofile,
          // naddr)
          GoRoute(
            path: '/:${AppRoutes.nostrIdParam}',
            builder: (_, state) {
              final id = state.pathParameters[AppRoutes.nostrIdParam]!;
              return _dispatchNostrId(id.toLowerCase());
            },
          ),
        ],
      ),
    ],
  );

  /// Mailbox route + nested `email/:id` child, plus any other [routes]. The
  /// nested child means `context.go('/<mailbox>/email/<id>')` updates the URL
  /// and pushes EmailView on top of the mailbox in the navigator stack, so
  /// `pop()` returns to the mailbox naturally.
  ///
  /// That stack is a navigator of its own, which [MailboxShell] lays out
  /// beside the list when the mailbox has a reading pane.
  static ShellRoute _mailboxRoute(
    String path,
    Mailbox Function(GoRouterState state) mailboxOf, {
    List<RouteBase> routes = const [],
  }) {
    return ShellRoute(
      observers: [shellBackObserver.nested()],
      // Mailboxes are lateral peers (tab-like), not a hierarchy. Skip the
      // default slide so switching between them is instant. The nested
      // email child keeps the default transition.
      pageBuilder: (_, state, child) => NoTransitionPage(
        key: state.pageKey,
        child: MailboxShell(
          mailbox: mailboxOf(state),
          openEmailId: state.pathParameters['id'],
          child: child,
        ),
      ),
      routes: [
        GoRoute(
          path: path,
          pageBuilder: (_, state) {
            final mailbox = mailboxOf(state);
            return NoTransitionPage(
              key: state.pageKey,
              child: ReadingPaneBuilder(
                mailbox: mailbox,
                builder: (_, hasReadingPane) => hasReadingPane
                    ? const ReadingPaneEmpty()
                    : InboxView(mailbox: mailbox),
              ),
            );
          },
          routes: [
            GoRoute(
              path: AppRoutes.emailSegment,
              onExit: _leaveEmail,
              builder: (_, state) {
                final id = state.pathParameters['id']!;
                _ensureEmailController(
                  id,
                  mailboxOf(state),
                  extra: state.extra,
                );
                // go_router keeps the page when only :id changes.
                return EmailView(key: ValueKey(id));
              },
            ),
            ...routes,
          ],
        ),
      ],
    );
  }

  /// Created on first use and kept.
  static void _registerOnce<T extends ChangeNotifier>(T Function() create) {
    if (GetIt.I.isRegistered<T>()) return;
    GetIt.I.registerLazySingleton(
      create,
      dispose: (controller) => controller.dispose(),
    );
  }

  /// One set per entry to the hosting route, shared by the save button, the
  /// sections and the exit guard.
  static void _ensureHostingControllers() {
    if (GetIt.I.isRegistered<Nip65RelaysController>()) return;
    GetIt.I
      ..registerLazySingleton(
        Nip65RelaysController.new,
        dispose: (controller) => controller.dispose(),
      )
      ..registerLazySingleton(
        DmRelaysController.new,
        dispose: (controller) => controller.dispose(),
      )
      ..registerLazySingleton(
        PrivateRelaysController.new,
        dispose: (controller) => controller.dispose(),
      )
      ..registerLazySingleton(
        BlossomServersController.new,
        dispose: (controller) => controller.dispose(),
      )
      ..registerLazySingleton(
        BlossomInboxServersController.new,
        dispose: (controller) => controller.dispose(),
      )
      ..registerLazySingleton(
        BridgesController.new,
        dispose: (controller) => controller.dispose(),
      );
  }

  static void _disposeHostingControllers() {
    GetIt.I
      ..unregister<Nip65RelaysController>()
      ..unregister<DmRelaysController>()
      ..unregister<PrivateRelaysController>()
      ..unregister<BlossomServersController>()
      ..unregister<BlossomInboxServersController>()
      ..unregister<BridgesController>();
  }

  /// Reopening the email last left is a new visit, which marks it read again.
  /// The controller stays registered on exit: the leaving screen still reads it.
  static String? _leftEmailId;

  static bool _leaveEmail(BuildContext _, GoRouterState state) {
    _leftEmailId = state.pathParameters['id'];
    return true;
  }

  /// (Re)register EmailController for `eventReference` only when needed.
  /// Builders can fire on rebuilds (refreshListenable, theme changes);
  /// we must not nuke an in-flight controller for the same event/mailbox.
  /// An [extra] email is the preloaded one, dropped by web history restores.
  static void _ensureEmailController(
    String eventReference,
    Mailbox? mailbox, {
    Object? extra,
  }) {
    if (GetIt.I.isRegistered<EmailController>()) {
      final existing = GetIt.I<EmailController>();
      if (existing.eventReference == eventReference &&
          existing.mailbox == mailbox &&
          eventReference != _leftEmailId) {
        return;
      }
      GetIt.I.unregister<EmailController>();
    }
    _leftEmailId = null;
    GetIt.I.registerSingleton(
      EmailController(
        eventReference: eventReference,
        mailbox: mailbox,
        preloaded: extra is Email ? extra : null,
      ),
      dispose: (controller) => controller.dispose(),
    );
  }

  /// One per visit, so each visit reloads. The theme opened from the page
  /// shares it.
  static void _ensureCommunityThemesController() {
    if (GetIt.I.isRegistered<CommunityThemesController>()) return;
    GetIt.I.registerLazySingleton(
      CommunityThemesController.new,
      dispose: (controller) => controller.dispose(),
    );
  }

  static void _ensureCommunityThemeController({
    required String pubkey,
    required String identifier,
    List<String> relays = const [],
  }) {
    if (GetIt.I.isRegistered<CommunityThemeController>()) {
      final existing = GetIt.I<CommunityThemeController>();
      if (existing.pubkey == pubkey && existing.identifier == identifier) {
        return;
      }
      GetIt.I.unregister<CommunityThemeController>();
    }
    GetIt.I.registerSingleton(
      CommunityThemeController(
        pubkey: pubkey,
        identifier: identifier,
        relays: relays,
      ),
      dispose: (controller) => controller.dispose(),
    );
  }

  static Widget _communityThemeView(Map<String, String> parameters) {
    final npub = parameters[AppRoutes.communityThemeAuthorParam]!.toLowerCase();
    final pubkey = npub.startsWith('npub1') ? Nip19.decode(npub) : '';
    if (pubkey.isEmpty) return const NotFoundView();
    _ensureCommunityThemeController(
      pubkey: pubkey,
      identifier: parameters[AppRoutes.communityThemeIdentifierParam]!,
    );
    return const CommunityThemeView();
  }

  static Widget _dispatchNostrId(String id) {
    if (id.startsWith('npub1') || id.startsWith('nprofile1')) {
      return ProfileShareView(bech32: id);
    }

    if (id.startsWith('naddr1')) {
      final Naddr naddr;
      try {
        naddr = Nip19.decodeNaddr(id);
      } catch (_) {
        return const NotFoundView();
      }
      if (naddr.kind != CommunityTheme.kind) return const NotFoundView();
      _registerOnce(BackgroundsController.new);
      _ensureCommunityThemeController(
        pubkey: naddr.pubkey,
        identifier: naddr.identifier,
        relays: naddr.relays ?? const [],
      );
      return const CommunityThemeView();
    }

    if (nostrEventReferenceFromString(id) == null) {
      return const NotFoundView();
    }

    // Share-link entry point: mailbox context is unknown.
    _ensureEmailController(id, null);
    return const EmailView();
  }

  static String? _globalRedirect(BuildContext context, GoRouterState state) {
    final loc = state.matchedLocation;
    final storage = GetIt.I<StorageService>();
    final auth = GetIt.I<AuthController>();

    // 1. Onboarding gate
    if (!storage.hasSeenOnboarding && loc != AppRoutes.onboarding) {
      return AppRoutes.onboarding;
    }

    // 2. Guest paths: don't force auth on /login or /onboarding,
    // but kick logged-in users off /login. Exception: after a fresh signup
    // we want LoginView to render SyncCodeExplanationView (nsec backup).
    const publicPaths = {
      AppRoutes.login,
      AppRoutes.onboarding,
      AppRoutes.accountDeleted,
    };
    if (publicPaths.contains(loc)) {
      if (auth.isLoggedIn.value &&
          loc == AppRoutes.login &&
          !auth.showSyncCodeExplanation.value) {
        return auth.needsRelayListSetup.value
            ? AppRoutes.relaySetup
            : AppRoutes.inbox;
      }
      return null;
    }

    // 3. Protected paths require auth.
    if (!auth.isLoggedIn.value) {
      return AppRoutes.login;
    }

    // 4. The app is unusable without a NIP-65 relay list, bar account
    // management, and the setup screen must not offer to overwrite one that
    // exists.
    final needsSetup = auth.needsRelayListSetup.value;
    if (needsSetup &&
        loc != AppRoutes.relaySetup &&
        !loc.startsWith(AppRoutes.accounts)) {
      return AppRoutes.relaySetup;
    }
    if (!needsSetup && loc == AppRoutes.relaySetup) return AppRoutes.inbox;

    return null;
  }
}
