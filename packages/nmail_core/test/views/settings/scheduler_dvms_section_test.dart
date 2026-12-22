import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:ndk/ndk.dart';
import 'package:nostr_mail/nostr_mail.dart';
import 'package:sembast/sembast_memory.dart' hide Finder;

import 'package:nmail_core/config/nostr_config.dart';
import 'package:nmail_core/controllers/settings_controller.dart';
import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/services/metadata_service.dart';
import 'package:nmail_core/services/nostr_mail_service.dart';
import 'package:nmail_core/services/storage_service.dart';
import 'package:nmail_core/services/theme_service.dart';
import 'package:nmail_core/utils/nostr_utils.dart';
import 'package:nmail_core/views/settings/widgets/scheduler_dvms_section.dart';

import '../../helpers/fake_metadata_service.dart';
import '../../helpers/fake_scheduler_dvm_list.dart';

class _FakeNostrMailService extends NostrMailService with FakeSchedulerDvmList {
  @override
  String? getPublicKey() => 'a' * 64;
}

const _pubkey =
    '3bf0c63fcb93463407af97a5e5ee64fa883d107ef9e558472c4eb9aaaefa459d';

void main() {
  late _FakeNostrMailService service;
  late FakeMetadataService metadata;
  late Ndk ndk;

  final defaultDvm = find.text(shortNpub(NostrConfig.schedulerDvm));
  final ownDvm = find.text(shortNpub(_pubkey));
  final removeButtons = find.byTooltip('Remove');

  setUp(() async {
    ndk = Ndk(
      NdkConfig(
        cache: MemCacheManager(),
        eventVerifier: Bip340EventVerifier(useIsolate: false),
        bootstrapRelays: const [],
        logLevel: LogLevel.off,
      ),
    );
    GetIt.I.registerSingleton<Ndk>(ndk);
    GetIt.I.registerSingleton(
      StorageService()
        ..db = await newDatabaseFactoryMemory().openDatabase('settings'),
    );
    metadata = FakeMetadataService();
    GetIt.I.registerSingleton<MetadataService>(metadata);
    service = _FakeNostrMailService();
    GetIt.I.registerSingleton<NostrMailService>(service);
    GetIt.I.registerSingleton(ThemeService());
    GetIt.I.registerSingleton(SettingsController());
  });

  tearDown(() async {
    await GetIt.I.reset();
    await ndk.destroy();
  });

  Future<void> pump(WidgetTester tester) => tester.pumpWidget(
    const MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: Locale('en'),
      home: Scaffold(body: SchedulerDvmsSection()),
    ),
  );

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Future<void> add(WidgetTester tester, String reference) async {
    await tester.tap(find.text('Add a service'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), reference);
    await tester.pump();
    await tap(tester, find.text('Add'));
  }

  List<String> listed() => [for (final dvm in service.listed) dvm.pubkey];

  testWidgets('keeps the default beside an added DVM', (tester) async {
    await pump(tester);
    expect(defaultDvm, findsOneWidget);
    expect(removeButtons, findsNothing);

    await add(tester, Nip19.encodePubKey(_pubkey));
    expect(defaultDvm, findsOneWidget);
    expect(ownDvm, findsOneWidget);
    expect(removeButtons, findsNWidgets(2));
    expect(listed(), [NostrConfig.schedulerDvm, _pubkey]);
  });

  testWidgets('names a DVM after its profile once it arrives', (tester) async {
    await pump(tester);
    expect(defaultDvm, findsOneWidget);

    metadata.resolve(
      Metadata(pubKey: NostrConfig.schedulerDvm, name: 'Scheduler'),
    );
    await tester.pump();
    expect(defaultDvm, findsNothing);
    expect(find.text('Scheduler'), findsOneWidget);
    expect(find.text('Default service'), findsOneWidget);
  });

  testWidgets('adding a known DVM again only changes its relays', (
    tester,
  ) async {
    await pump(tester);
    await add(tester, Nip19.encodePubKey(_pubkey));
    await add(
      tester,
      Nip19.encodeNprofile(pubkey: _pubkey, relays: ['wss://dvm.example.com']),
    );

    expect(ownDvm, findsOneWidget);
    expect(find.text('dvm.example.com'), findsOneWidget);
  });

  testWidgets('removes the default, offers it back, and never ends up empty', (
    tester,
  ) async {
    await pump(tester);
    await add(tester, Nip19.encodePubKey(_pubkey));

    await tap(tester, removeButtons.first);
    expect(defaultDvm, findsNothing);
    expect(find.widgetWithText(ActionChip, 'Default service'), findsOneWidget);

    await tap(tester, removeButtons);
    expect(ownDvm, findsNothing);
    expect(defaultDvm, findsOneWidget);
    expect(find.byType(ActionChip), findsNothing);
    expect(listed(), isEmpty);
  });

  testWidgets('leaves the default out of the list when it is alone', (
    tester,
  ) async {
    await pump(tester);
    await add(tester, Nip19.encodePubKey(_pubkey));
    await tap(tester, removeButtons.last);
    expect(defaultDvm, findsOneWidget);
    expect(listed(), isEmpty);
  });

  testWidgets('puts the list back when it could not be saved', (tester) async {
    service.isUnreachable = true;
    await pump(tester);
    await add(tester, Nip19.encodePubKey(_pubkey));

    expect(ownDvm, findsNothing);
    expect(defaultDvm, findsOneWidget);
    expect(find.text('Could not save. Try again.'), findsOneWidget);
    await tester.pump(const Duration(seconds: 10));
    await tester.pumpAndSettle();
  });

  testWidgets('marks a DVM that stopped answering until it answers again', (
    tester,
  ) async {
    await pump(tester);
    await add(tester, Nip19.encodePubKey(_pubkey));
    final now = DateTime.now();

    Future<void> emit(ScheduledEmailStatus own) async {
      service.scheduledEmails.add([
        ScheduledEmail(
          packageId: 'package',
          scheduleAt: now,
          from: null,
          to: const [],
          cc: const [],
          bcc: const [],
          subject: '',
          bodyPreview: '',
          isPublic: false,
          attachmentNames: const [],
          status: ScheduledEmailStatus.published,
          dvms: [
            const ScheduledEmailDvm(
              pubkey: NostrConfig.schedulerDvm,
              status: ScheduledEmailStatus.published,
            ),
            ScheduledEmailDvm(pubkey: _pubkey, status: own),
          ],
          createdAt: now.subtract(const Duration(hours: 2)),
        ),
      ]);
      await tester.pumpAndSettle();
    }

    final silent = find.text('Not responding');
    expect(silent, findsNothing);

    await emit(ScheduledEmailStatus.pending);
    expect(silent, findsOneWidget);
    expect(
      find.descendant(
        of: find.ancestor(of: silent, matching: find.byType(ListTile)),
        matching: ownDvm,
      ),
      findsOneWidget,
    );

    await emit(ScheduledEmailStatus.published);
    expect(silent, findsNothing);
  });

  testWidgets('refuses what is not a DVM', (tester) async {
    await pump(tester);
    await tester.tap(find.text('Add a service'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'wss://dvm.example.com');
    await tester.pump();

    expect(find.text('Enter an npub or an nprofile'), findsOneWidget);
    expect(
      tester.widget<TextButton>(find.widgetWithText(TextButton, 'Add')),
      isA<TextButton>().having((b) => b.onPressed, 'onPressed', isNull),
    );
  });
}
