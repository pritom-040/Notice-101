import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/entities/notice_filter.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_providers.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice_101/features/notices/presentation/controllers/notices_controller.dart';

class _FakeNoticeRepository implements NoticeRepository {
  _FakeNoticeRepository(this.notices);

  final List<Notice> notices;
  bool failNextRead = false;
  bool failNextReadAll = false;
  int markAsReadCalls = 0;
  Completer<void>? pendingReadCompleter;

  @override
  Future<List<Notice>> fetchNotices({bool unreadOnly = false}) async {
    if (unreadOnly) {
      return notices.where((n) => !n.isRead).toList();
    }
    return List<Notice>.from(notices);
  }

  @override
  Future<void> markAsRead(String id) async {
    markAsReadCalls++;
    if (pendingReadCompleter != null) {
      await pendingReadCompleter!.future;
    }
    if (failNextRead) {
      failNextRead = false;
      throw const NoticeFailure(NoticeErrorType.saveReadFailed);
    }
  }

  @override
  Future<void> markAsUnread(String id) async {}

  @override
  Future<int> markAllAsRead() async {
    if (failNextReadAll) {
      failNextReadAll = false;
      throw const NoticeFailure(NoticeErrorType.saveReadAllFailed);
    }
    return notices.where((n) => !n.isRead).length;
  }
}

void main() {
  List<Notice> sampleNotices() => const [
    Notice(
      id: 'n_1',
      category: NoticeCategory.exams,
      titleEn: 'Exam routine',
      titleBn: 'পরীক্ষার রুটিন',
      bodyEn: 'Full exam body',
      bodyBn: 'বিস্তারিত',
      publishedAt: '09:00:00',
      isRead: false,
    ),
    Notice(
      id: 'n_2',
      category: NoticeCategory.classes,
      titleEn: 'Live class',
      titleBn: 'লাইভ ক্লাস',
      bodyEn: 'Class body',
      bodyBn: 'ক্লাস',
      publishedAt: '10:00:00',
      isRead: true,
    ),
  ];

  test('optimistically marks read on open, guards double-tap, and rolls back on failure', () async {
    final repo = _FakeNoticeRepository(sampleNotices());
    final container = ProviderContainer(
      overrides: [noticeRepositoryProvider.overrideWithValue(repo)],
    );
    addTearDown(container.dispose);

    final initial = await container.read(noticesControllerProvider.future);
    expect(initial.unreadCount, 1);

    // Hold markAsRead open to verify optimistic update + double-tap guard.
    repo.pendingReadCompleter = Completer<void>();
    repo.failNextRead = true;

    final notifier = container.read(noticesControllerProvider.notifier);
    final firstTap = notifier.onNoticeTapped('n_1');

    // Optimistically expanded and marked read immediately.
    final midState = container.read(noticesControllerProvider).value!;
    expect(midState.expandedIds, contains('n_1'));
    expect(midState.unreadCount, 0);
    expect(midState.savingIds, contains('n_1'));

    // Second tap while save is in flight collapses & re-expands without duplicate save.
    await notifier.onNoticeTapped('n_1');
    await notifier.onNoticeTapped('n_1');
    expect(repo.markAsReadCalls, 1);

    // Complete with failure -> must roll back to unread + emit saveReadFailed.
    repo.pendingReadCompleter!.complete();
    await firstTap;

    final rolledBack = container.read(noticesControllerProvider).value!;
    expect(rolledBack.unreadCount, 1);
    expect(rolledBack.notices.firstWhere((n) => n.id == 'n_1').isRead, isFalse);
    expect(rolledBack.feedbackEvent?.kind, NoticeFeedbackKind.saveReadFailed);
  });

  test(
    'markAllAsRead rolls back on failure and preserves already-read items',
    () async {
      final repo = _FakeNoticeRepository(sampleNotices())
        ..failNextReadAll = true;
      final container = ProviderContainer(
        overrides: [noticeRepositoryProvider.overrideWithValue(repo)],
      );
      addTearDown(container.dispose);

      await container.read(noticesControllerProvider.future);
      final notifier = container.read(noticesControllerProvider.notifier);

      await notifier.markAllAsRead();

      final state = container.read(noticesControllerProvider).value!;
      expect(state.unreadCount, 1);
      expect(state.notices.firstWhere((n) => n.id == 'n_1').isRead, isFalse);
      expect(state.notices.firstWhere((n) => n.id == 'n_2').isRead, isTrue);
      expect(state.feedbackEvent?.kind, NoticeFeedbackKind.saveReadAllFailed);
    },
  );

  test('filters by Unread and Category', () async {
    final repo = _FakeNoticeRepository(sampleNotices());
    final container = ProviderContainer(
      overrides: [noticeRepositoryProvider.overrideWithValue(repo)],
    );
    addTearDown(container.dispose);

    await container.read(noticesControllerProvider.future);
    final notifier = container.read(noticesControllerProvider.notifier);

    notifier.toggleUnreadFilter();
    expect(
      container
          .read(noticesControllerProvider)
          .value!
          .filteredNotices
          .map((n) => n.id),
      ['n_1'],
    );

    notifier.toggleCategoryFilter(NoticeCategoryFilter.classes);
    expect(
      container.read(noticesControllerProvider).value!.filteredNotices,
      isEmpty,
    );

    notifier.selectAllFilters();
    expect(
      container.read(noticesControllerProvider).value!.filteredNotices.length,
      2,
    );
  });
}
