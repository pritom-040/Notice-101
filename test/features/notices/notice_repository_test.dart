import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/features/notices/data/datasources/mock_notice_adapter.dart';
import 'package:notice_101/features/notices/data/datasources/notice_local_storage.dart';
import 'package:notice_101/features/notices/data/repositories/notice_repository_impl.dart';
import 'package:notice_101/features/notices/domain/entities/notice_filter.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _TestAssetBundle extends CachingAssetBundle {
  _TestAssetBundle(this._payload);
  final String _payload;

  @override
  Future<ByteData> load(String key) async {
    final bytes = Uint8List.fromList(utf8.encode(_payload));
    return ByteData.view(bytes.buffer);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const sampleJson = '''
  {
    "notices": [
      {
        "id": "n_001",
        "category": "classes",
        "title_en": "Class rescheduled",
        "title_bn": "ক্লাসের সময় পরিবর্তন",
        "body_en": "Tomorrow Math moves to 5 PM.",
        "body_bn": "আগামীকালের গণিত ক্লাস ৫টায় হবে।",
        "published_at": "09:45:00",
        "is_read": false
      },
      {
        "id": "n_002",
        "category": "general",
        "title_en": "Holiday notice",
        "title_bn": "ছুটির বিজ্ঞপ্তি",
        "body_en": "Monday is off.",
        "body_bn": "সোমবার ক্লাস বন্ধ।",
        "published_at": "11:59:59",
        "is_read": true
      }
    ]
  }
  ''';

  Future<(NoticeRepositoryImpl, MockNoticeAdapter, SharedPreferences)>
  createSut() async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final storage = NoticeLocalStorage(prefs);
    final adapter = MockNoticeAdapter(
      localStorage: storage,
      assetBundle: _TestAssetBundle(sampleJson),
      loadDelay: Duration.zero,
      saveDelay: Duration.zero,
    );
    final dio = Dio(BaseOptions(baseUrl: 'https://mock.notice101.local'))
      ..httpClientAdapter = adapter;
    final repo = NoticeRepositoryImpl(dio: dio, localStorage: storage);
    return (repo, adapter, prefs);
  }

  test('fetches all notices and unread-only notices', () async {
    final (repo, _, _) = await createSut();

    final all = await repo.fetchNotices();
    expect(all.length, 2);
    expect(all.first.id, 'n_001');
    expect(all.first.isRead, isFalse);

    final unread = await repo.fetchNotices(unreadOnly: true);
    expect(unread.length, 1);
    expect(unread.single.id, 'n_001');
  });

  test(
    'markAsRead updates memory and survives app restart via local storage',
    () async {
      final (repo, _, prefs) = await createSut();
      await repo.fetchNotices();
      await repo.markAsRead('n_001');

      // Simulate app restart with fresh adapter & repository using same SharedPreferences.
      final restartedStorage = NoticeLocalStorage(prefs);
      final restartedAdapter = MockNoticeAdapter(
        localStorage: restartedStorage,
        assetBundle: _TestAssetBundle(sampleJson),
        loadDelay: Duration.zero,
        saveDelay: Duration.zero,
      );
      final restartedDio = Dio(
        BaseOptions(baseUrl: 'https://mock.notice101.local'),
      )..httpClientAdapter = restartedAdapter;
      final restartedRepo = NoticeRepositoryImpl(
        dio: restartedDio,
        localStorage: restartedStorage,
      );

      final reloaded = await restartedRepo.fetchNotices();
      expect(reloaded.firstWhere((n) => n.id == 'n_001').isRead, isTrue);
    },
  );

  test(
    'markAllAsRead marks remaining unread items and returns count',
    () async {
      final (repo, _, _) = await createSut();
      await repo.fetchNotices();

      final updated = await repo.markAllAsRead();
      expect(updated, 1);

      final all = await repo.fetchNotices();
      expect(all.every((n) => n.isRead), isTrue);
    },
  );

  test('failNextLoadOnce fails once and succeeds on retry', () async {
    final (repo, adapter, _) = await createSut();
    adapter.failNextLoadOnce = true;

    await expectLater(
      repo.fetchNotices(),
      throwsA(
        isA<NoticeFailure>().having(
          (f) => f.type,
          'type',
          NoticeErrorType.loadFailed,
        ),
      ),
    );

    final retryResult = await repo.fetchNotices();
    expect(retryResult.length, 2);
  });

  test('failNextSaveOnce fails once without mutating read state', () async {
    final (repo, adapter, _) = await createSut();
    await repo.fetchNotices();
    adapter.failNextSaveOnce = true;

    await expectLater(
      repo.markAsRead('n_001'),
      throwsA(
        isA<NoticeFailure>().having(
          (f) => f.type,
          'type',
          NoticeErrorType.saveReadFailed,
        ),
      ),
    );

    final notices = await repo.fetchNotices();
    expect(notices.firstWhere((n) => n.id == 'n_001').isRead, isFalse);
  });
}
