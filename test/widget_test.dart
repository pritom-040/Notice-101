import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/app/app.dart';
import 'package:notice_101/core/storage/shared_preferences_provider.dart';
import 'package:notice_101/features/notices/data/datasources/mock_notice_adapter.dart';
import 'package:notice_101/features/notices/data/datasources/notice_local_storage.dart';
import 'package:notice_101/features/notices/data/repositories/notice_repository_impl.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_providers.dart';
import 'package:notice_101/features/notices/presentation/widgets/notices_skeleton_list.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _InMemoryAssetLoader extends AssetLoader {
  const _InMemoryAssetLoader(this.translations);
  final Map<String, Map<String, dynamic>> translations;

  @override
  Future<Map<String, dynamic>?> load(String path, Locale locale) async {
    return translations[locale.languageCode];
  }
}

class _InMemoryAssetBundle extends CachingAssetBundle {
  _InMemoryAssetBundle(this._assets);
  final Map<String, String> _assets;

  @override
  Future<ByteData> load(String key) async {
    final content = _assets[key];
    if (content == null) {
      throw FlutterError('Missing test asset: $key');
    }
    final bytes = Uint8List.fromList(utf8.encode(content));
    return ByteData.view(bytes.buffer);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Map<String, Map<String, dynamic>> translations;
  late String noticesJson;

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();

    final enRaw = await rootBundle.loadString('assets/translations/en.json');
    final bnRaw = await rootBundle.loadString('assets/translations/bn.json');
    noticesJson = await rootBundle.loadString('assets/mock/notices.json');

    translations = {
      'en': jsonDecode(enRaw) as Map<String, dynamic>,
      'bn': jsonDecode(bnRaw) as Map<String, dynamic>,
    };
  });

  Future<Widget> buildTestApp({
    required SharedPreferences prefs,
    required MockNoticeAdapter adapter,
  }) async {
    final storage = NoticeLocalStorage(prefs);
    final dio = Dio(BaseOptions(baseUrl: 'https://mock.notice101.local'))
      ..httpClientAdapter = adapter;
    final repo = NoticeRepositoryImpl(dio: dio, localStorage: storage);

    return EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('bn')],
      path: 'assets/translations',
      assetLoader: _InMemoryAssetLoader(translations),
      fallbackLocale: const Locale('en'),
      startLocale: const Locale('en'),
      saveLocale: false,
      child: ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          noticeRepositoryProvider.overrideWithValue(repo),
          noticeMockDebugControlProvider.overrideWithValue(adapter),
        ],
        child: const Notice101App(),
      ),
    );
  }

  MockNoticeAdapter createAdapter(
    SharedPreferences prefs, {
    Duration loadDelay = const Duration(milliseconds: 200),
    Duration saveDelay = const Duration(milliseconds: 50),
  }) {
    return MockNoticeAdapter(
      localStorage: NoticeLocalStorage(prefs),
      assetBundle: _InMemoryAssetBundle({
        'assets/mock/notices.json': noticesJson,
      }),
      loadDelay: loadDelay,
      saveDelay: saveDelay,
    );
  }

  testWidgets(
    'displays skeleton loading, then notices, then expands & marks read',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final adapter = createAdapter(prefs);

      final app = await buildTestApp(prefs: prefs, adapter: adapter);
      await tester.pumpWidget(app);
      await tester.pump();
      await tester.pump();

      expect(find.byType(NoticesSkeletonList), findsOneWidget);

      await tester.pump(const Duration(milliseconds: 250));
      await tester.pumpAndSettle();

      expect(find.text('Class rescheduled'), findsOneWidget);
      expect(find.text('6 unread'), findsOneWidget);

      await tester.tap(find.text('Class rescheduled'));
      await tester.pump();

      expect(find.text('5 unread'), findsOneWidget);
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pumpAndSettle();

      expect(
        find.text("Tomorrow's Math class moves from 4 PM to 5 PM."),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'shows error state and retries, and shows rollback snackbar on save failure',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final adapter = createAdapter(
        prefs,
        loadDelay: const Duration(milliseconds: 20),
        saveDelay: const Duration(milliseconds: 20),
      )..failNextLoadOnce = true;

      final app = await buildTestApp(prefs: prefs, adapter: adapter);
      await tester.pumpWidget(app);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));
      await tester.pumpAndSettle();

      expect(find.text("Couldn't load notices"), findsOneWidget);
      expect(find.text('Retry'), findsOneWidget);

      await tester.tap(find.text('Retry'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));
      await tester.pumpAndSettle();

      expect(find.text('Class rescheduled'), findsOneWidget);

      adapter.failNextSaveOnce = true;
      await tester.tap(find.text('Class rescheduled'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));
      await tester.pumpAndSettle();

      expect(find.text("Couldn't mark as read"), findsOneWidget);
      expect(find.text('RETRY'), findsOneWidget);
      expect(find.text('6 unread'), findsOneWidget);
    },
  );

  testWidgets('shows empty view when mock API returns no notices', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final adapter = createAdapter(
      prefs,
      loadDelay: const Duration(milliseconds: 20),
    )..simulateEmptyOnce = true;

    final app = await buildTestApp(prefs: prefs, adapter: adapter);
    await tester.pumpWidget(app);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));
    await tester.pumpAndSettle();

    expect(find.text('No notices yet'), findsOneWidget);
  });

  testWidgets(
    'switches to Bangla and shows all-caught-up empty state on Unread filter',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final adapter = createAdapter(
        prefs,
        loadDelay: const Duration(milliseconds: 20),
        saveDelay: const Duration(milliseconds: 20),
      );

      final app = await buildTestApp(prefs: prefs, adapter: adapter);
      await tester.pumpWidget(app);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));
      await tester.pumpAndSettle();

      // Mark all read and open Unread filter -> "You're all caught up"
      await tester.tap(find.text('Mark all read'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Unread'));
      await tester.pumpAndSettle();
      expect(find.text("You're all caught up"), findsOneWidget);

      // Switch to Bangla
      await tester.tap(find.text('বাংলা'));
      await tester.pumpAndSettle();
      expect(find.text('নোটিশসমূহ'), findsOneWidget);
      expect(find.text('সব নোটিশ পড়া হয়ে গেছে'), findsOneWidget);
    },
  );
}
