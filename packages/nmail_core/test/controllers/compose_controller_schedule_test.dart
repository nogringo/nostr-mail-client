import 'package:flutter_quill/flutter_quill.dart' show Document;
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:ndk/ndk.dart';
import 'package:nostr_mail/nostr_mail.dart'
    show NostrMailClient, ScheduledEmail;
import 'package:sembast/sembast_memory.dart';

import 'package:nmail_core/config/nostr_config.dart';
import 'package:nmail_core/controllers/compose_controller.dart';
import 'package:nmail_core/controllers/settings_controller.dart';
import 'package:nmail_core/models/recipient.dart';
import 'package:nmail_core/models/scheduler_dvm.dart';
import 'package:nmail_core/services/contacts_service.dart';
import 'package:nmail_core/services/metadata_service.dart';
import 'package:nmail_core/services/nostr_mail_service.dart';
import 'package:nmail_core/services/storage_service.dart';
import 'package:nmail_core/services/theme_service.dart';

import '../helpers/fake_metadata_service.dart';
import '../helpers/fake_scheduler_dvm_list.dart';

class _FakeMailClient implements NostrMailClient {
  Map<Symbol, dynamic>? scheduled;

  @override
  dynamic noSuchMethod(Invocation invocation) {
    if (invocation.memberName != #scheduleMime) {
      return super.noSuchMethod(invocation);
    }
    scheduled = invocation.namedArguments;
    return Future.value(
      ScheduledEmail(
        packageId: 'package',
        scheduleAt: DateTime(2030),
        from: null,
        to: const [],
        cc: const [],
        bcc: const [],
        subject: '',
        bodyPreview: '',
        isPublic: false,
        attachmentNames: const [],
        status: .pending,
        createdAt: DateTime(2026),
      ),
    );
  }
}

class _FakeNostrMailService extends NostrMailService with FakeSchedulerDvmList {
  _FakeNostrMailService(this._client);

  final NostrMailClient _client;

  @override
  NostrMailClient get client => _client;
}

const _pubkey =
    '3bf0c63fcb93463407af97a5e5ee64fa883d107ef9e558472c4eb9aaaefa459d';

const _otherPubkey =
    '82341f882b6eabcd2ba7f1ef90aad961cf074af15b9ef44a09f9d2a8fbfbe6a2';

void main() {
  late Ndk ndk;
  late Database db;
  late _FakeMailClient mailClient;
  late ComposeController controller;

  setUp(() async {
    ndk = Ndk(
      NdkConfig(
        cache: MemCacheManager(),
        eventVerifier: Bip340EventVerifier(useIsolate: false),
        bootstrapRelays: const [],
        logLevel: LogLevel.off,
      ),
    );
    db = await newDatabaseFactoryMemory().openDatabase('settings');
    mailClient = _FakeMailClient();
    GetIt.I.registerSingleton<Ndk>(ndk);
    GetIt.I.registerSingleton(StorageService()..db = db);
    GetIt.I.registerSingleton(ThemeService());
    GetIt.I.registerSingleton<NostrMailService>(
      _FakeNostrMailService(mailClient),
    );
    GetIt.I.registerSingleton<MetadataService>(FakeMetadataService());
    GetIt.I.registerSingleton(SettingsController());
    GetIt.I.registerSingleton(
      ContactsService(),
      dispose: (service) => service.dispose(),
    );
    controller = ComposeController()
      ..recipients.add(
        Recipient(input: _pubkey, pubkey: _pubkey, type: RecipientType.nostr),
      );
  });

  tearDown(() async {
    await GetIt.I.reset();
    await ndk.destroy();
    await db.close();
  });

  Future<Map<Symbol, dynamic>> schedule() async {
    await controller.scheduleSend(
      subject: 'Hi',
      document: Document()..insert(0, 'Hello'),
      at: DateTime(2030),
    );
    return mailClient.scheduled!;
  }

  test('schedules with the default DVM until another is added', () async {
    final arguments = await schedule();
    expect(arguments[#dvmPubkeys], [NostrConfig.schedulerDvm]);
    expect(arguments[#dvmReadRelays], [NostrConfig.schedulerDvmRelay]);
  });

  test('schedules with every DVM of the settings and their relays', () async {
    final settings = GetIt.I<SettingsController>();
    SchedulerDvm nprofile(String pubkey, List<String> relays) =>
        SchedulerDvm.tryParse(
          Nip19.encodeNprofile(pubkey: pubkey, relays: relays),
        )!;
    await settings.addSchedulerDvm(
      nprofile(_pubkey, ['wss://one.example.com', 'wss://shared.example.com']),
    );
    await settings.addSchedulerDvm(
      nprofile(_otherPubkey, [
        'wss://shared.example.com',
        'wss://two.example.com',
      ]),
    );

    final arguments = await schedule();
    expect(arguments[#dvmPubkeys], [
      NostrConfig.schedulerDvm,
      _pubkey,
      _otherPubkey,
    ]);
    expect(arguments[#dvmReadRelays], [
      NostrConfig.schedulerDvmRelay,
      'wss://one.example.com',
      'wss://shared.example.com',
      'wss://two.example.com',
    ]);
  });
}
