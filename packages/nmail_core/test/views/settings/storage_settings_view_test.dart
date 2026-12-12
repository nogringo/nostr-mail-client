import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';

import 'package:nmail_core/l10n/generated/app_localizations.dart';
import 'package:nmail_core/services/storage_usage_service.dart';
import 'package:nmail_core/views/settings/storage_settings_view.dart';

const _mebibyte = 1024 * 1024;

class _FakeStorageUsageService implements StorageUsageService {
  var freed = false;

  @override
  Future<StorageUsage> measure() async => StorageUsage(
    mail: StoreSize(bytes: 100 * _mebibyte, freeBytes: freed ? 0 : _mebibyte),
    nostrEvents: const StoreSize(bytes: 50 * _mebibyte, freeBytes: 0),
    blobBytes: 10 * _mebibyte,
    extractedAttachmentBytes: freed ? 0 : _mebibyte,
  );

  @override
  Future<void> freeSpace() async => freed = true;

  @override
  Future<void> compactIfWasteful() async {}
}

void main() {
  late _FakeStorageUsageService service;

  setUp(() {
    service = _FakeStorageUsageService();
    GetIt.I.registerSingleton<StorageUsageService>(service);
  });

  tearDown(() => GetIt.I.reset());

  Future<void> pump(WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: const StorageSettingsView(),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('shows the space each store takes', (tester) async {
    await pump(tester);

    expect(find.text('160.0 MB in total'), findsOneWidget);
    expect(find.text('100.0 MB'), findsOneWidget);
    expect(find.text('50.0 MB'), findsOneWidget);
    expect(find.text('10.0 MB'), findsOneWidget);
    expect(
      find.text('2.0 MB to recover without losing anything'),
      findsOneWidget,
    );
  });

  testWidgets('freeing space measures again', (tester) async {
    await pump(tester);

    await tester.ensureVisible(find.text('Free up space'));
    await tester.tap(find.text('Free up space'));
    await tester.pumpAndSettle();

    expect(service.freed, isTrue);
    expect(find.text('Nothing to recover'), findsOneWidget);
  });
}
