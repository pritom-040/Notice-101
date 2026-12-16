import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/entities/notice_filter.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notices_controller.freezed.dart';
part 'notices_controller.g.dart';

enum NoticeFeedbackKind {
  saveReadFailed,
  saveUnreadFailed,
  saveReadAllFailed,
  swipedRead,
  swipedUnread,
  markedAllRead,
}

@freezed
abstract class NoticeFeedbackEvent with _$NoticeFeedbackEvent {
  const factory NoticeFeedbackEvent({
    required int id,
    required NoticeFeedbackKind kind,
    String? noticeId,
  }) = _NoticeFeedbackEvent;
}

@freezed
abstract class NoticesBoardState with _$NoticesBoardState {
  const factory NoticesBoardState({
    required List<Notice> notices,
    @Default(NoticeReadFilter.all) NoticeReadFilter readFilter,
    @Default(NoticeCategoryFilter.all) NoticeCategoryFilter categoryFilter,
    @Default(<String>{}) Set<String> expandedIds,
    @Default(<String>{}) Set<String> savingIds,
    @Default(false) bool isMarkingAllRead,
    NoticeFeedbackEvent? feedbackEvent,
  }) = _NoticesBoardState;
}

extension NoticesBoardStateX on NoticesBoardState {
  int get unreadCount => notices.where((n) => !n.isRead).length;

  List<Notice> get filteredNotices {
    final categoryTarget = categoryFilter.asCategory;
    return notices.where((n) {
      if (readFilter == NoticeReadFilter.unread && n.isRead) {
        return false;
      }
      if (categoryTarget != null && n.category != categoryTarget) {
        return false;
      }
      return true;
    }).toList();
  }
}

Duration? noNoticeAutoRetry(int retryCount, Object error) => null;

@Riverpod(retry: noNoticeAutoRetry)
class NoticesController extends _$NoticesController {
  int _nextEventId = 0;

  @override
  Future<NoticesBoardState> build() async {
    final notices = await ref.read(noticeRepositoryProvider).fetchNotices();
    return NoticesBoardState(notices: notices);
  }

  Future<void> refresh({bool showSkeleton = false}) async {
    final current = state.value;
    if (showSkeleton || current == null) {
      state = const AsyncLoading();
    }
    try {
      final notices = await ref.read(noticeRepositoryProvider).fetchNotices();
      if (!ref.mounted) return;
      state = AsyncData(
        current != null
            ? current.copyWith(notices: notices, feedbackEvent: null)
            : NoticesBoardState(notices: notices),
      );
    } catch (error, stackTrace) {
      if (!ref.mounted) return;
      state = AsyncError(error, stackTrace);
    }
  }

  void selectAllFilters() {
    final current = state.value;
    if (current == null) return;
    state = AsyncData(
      current.copyWith(
        readFilter: NoticeReadFilter.all,
        categoryFilter: NoticeCategoryFilter.all,
      ),
    );
  }

  void toggleUnreadFilter() {
    final current = state.value;
    if (current == null) return;
    final next = current.readFilter == NoticeReadFilter.unread
        ? NoticeReadFilter.all
        : NoticeReadFilter.unread;
    state = AsyncData(current.copyWith(readFilter: next));
  }

  void toggleCategoryFilter(NoticeCategoryFilter category) {
    final current = state.value;
    if (current == null) return;
    final next = current.categoryFilter == category
        ? NoticeCategoryFilter.all
        : category;
    state = AsyncData(current.copyWith(categoryFilter: next));
  }

  Future<void> onNoticeTapped(String id) async {
    final current = state.value;
    if (current == null) return;

    final index = current.notices.indexWhere((n) => n.id == id);
    if (index == -1) return;

    final notice = current.notices[index];
    final nextExpanded = Set<String>.from(current.expandedIds);
    final isExpanding = !nextExpanded.contains(id);
    if (isExpanding) {
      nextExpanded.add(id);
    } else {
      nextExpanded.remove(id);
    }

    // Always allow collapsing/expanding smoothly even if already read.
    if (notice.isRead || !isExpanding) {
      state = AsyncData(current.copyWith(expandedIds: nextExpanded));
      return;
    }

    // Double-tap guard: ignore duplicate save if one is already in flight.
    if (current.savingIds.contains(id) || current.isMarkingAllRead) {
      state = AsyncData(current.copyWith(expandedIds: nextExpanded));
      return;
    }

    await _markReadOptimistic(
      id: id,
      expandedIds: nextExpanded,
      emitUndoOnSuccess: false,
    );
  }

  Future<void> retryMarkAsRead(String id) async {
    final current = state.value;
    if (current == null) return;
    if (current.savingIds.contains(id) || current.isMarkingAllRead) return;

    await _markReadOptimistic(
      id: id,
      expandedIds: current.expandedIds,
      emitUndoOnSuccess: false,
    );
  }

  Future<void> toggleReadBySwipe(String id) async {
    final current = state.value;
    if (current == null) return;
    if (current.savingIds.contains(id) || current.isMarkingAllRead) return;

    final index = current.notices.indexWhere((n) => n.id == id);
    if (index == -1) return;

    final targetRead = !current.notices[index].isRead;
    if (targetRead) {
      await _markReadOptimistic(
        id: id,
        expandedIds: current.expandedIds,
        emitUndoOnSuccess: true,
      );
    } else {
      await _markUnreadOptimistic(id: id, emitUndoOnSuccess: true);
    }
  }

  Future<void> undoSwipeChange(String id, {required bool revertToRead}) async {
    final current = state.value;
    if (current == null) return;
    if (current.savingIds.contains(id) || current.isMarkingAllRead) return;

    if (revertToRead) {
      await _markReadOptimistic(
        id: id,
        expandedIds: current.expandedIds,
        emitUndoOnSuccess: false,
      );
    } else {
      await _markUnreadOptimistic(id: id, emitUndoOnSuccess: false);
    }
  }

  Future<void> markAllAsRead() async {
    final current = state.value;
    if (current == null) return;
    if (current.isMarkingAllRead || current.unreadCount == 0) return;

    final previousNotices = current.notices;
    final optimisticNotices = previousNotices
        .map((n) => n.isRead ? n : n.copyWith(isRead: true))
        .toList();

    state = AsyncData(
      current.copyWith(notices: optimisticNotices, isMarkingAllRead: true),
    );

    try {
      await ref.read(noticeRepositoryProvider).markAllAsRead();
      if (!ref.mounted) return;
      final latest = state.value;
      if (latest == null) return;
      state = AsyncData(
        latest.copyWith(
          isMarkingAllRead: false,
          feedbackEvent: _event(NoticeFeedbackKind.markedAllRead),
        ),
      );
    } catch (_) {
      if (!ref.mounted) return;
      final latest = state.value;
      if (latest == null) return;
      // Restore only the items that were unread before mark-all-read failed.
      final previousMap = {for (final n in previousNotices) n.id: n.isRead};
      final rolledBack = latest.notices
          .map((n) => n.copyWith(isRead: previousMap[n.id] ?? n.isRead))
          .toList();
      state = AsyncData(
        latest.copyWith(
          notices: rolledBack,
          isMarkingAllRead: false,
          feedbackEvent: _event(NoticeFeedbackKind.saveReadAllFailed),
        ),
      );
    }
  }

  Future<void> _markReadOptimistic({
    required String id,
    required Set<String> expandedIds,
    required bool emitUndoOnSuccess,
  }) async {
    final current = state.value;
    if (current == null) return;

    final updatedNotices = _withNoticeRead(current.notices, id, true);
    final nextSaving = Set<String>.from(current.savingIds)..add(id);

    state = AsyncData(
      current.copyWith(
        notices: updatedNotices,
        expandedIds: expandedIds,
        savingIds: nextSaving,
      ),
    );

    try {
      await ref.read(noticeRepositoryProvider).markAsRead(id);
      if (!ref.mounted) return;
      final latest = state.value;
      if (latest == null) return;
      final remainingSaving = Set<String>.from(latest.savingIds)..remove(id);
      state = AsyncData(
        latest.copyWith(
          savingIds: remainingSaving,
          feedbackEvent: emitUndoOnSuccess
              ? _event(NoticeFeedbackKind.swipedRead, noticeId: id)
              : latest.feedbackEvent,
        ),
      );
    } catch (_) {
      if (!ref.mounted) return;
      final latest = state.value;
      if (latest == null) return;
      final remainingSaving = Set<String>.from(latest.savingIds)..remove(id);
      final rolledBack = _withNoticeRead(latest.notices, id, false);
      state = AsyncData(
        latest.copyWith(
          notices: rolledBack,
          savingIds: remainingSaving,
          feedbackEvent: _event(
            NoticeFeedbackKind.saveReadFailed,
            noticeId: id,
          ),
        ),
      );
    }
  }

  Future<void> _markUnreadOptimistic({
    required String id,
    required bool emitUndoOnSuccess,
  }) async {
    final current = state.value;
    if (current == null) return;

    final updatedNotices = _withNoticeRead(current.notices, id, false);
    final nextSaving = Set<String>.from(current.savingIds)..add(id);

    state = AsyncData(
      current.copyWith(notices: updatedNotices, savingIds: nextSaving),
    );

    try {
      await ref.read(noticeRepositoryProvider).markAsUnread(id);
      if (!ref.mounted) return;
      final latest = state.value;
      if (latest == null) return;
      final remainingSaving = Set<String>.from(latest.savingIds)..remove(id);
      state = AsyncData(
        latest.copyWith(
          savingIds: remainingSaving,
          feedbackEvent: emitUndoOnSuccess
              ? _event(NoticeFeedbackKind.swipedUnread, noticeId: id)
              : latest.feedbackEvent,
        ),
      );
    } catch (_) {
      if (!ref.mounted) return;
      final latest = state.value;
      if (latest == null) return;
      final remainingSaving = Set<String>.from(latest.savingIds)..remove(id);
      final rolledBack = _withNoticeRead(latest.notices, id, true);
      state = AsyncData(
        latest.copyWith(
          notices: rolledBack,
          savingIds: remainingSaving,
          feedbackEvent: _event(
            NoticeFeedbackKind.saveUnreadFailed,
            noticeId: id,
          ),
        ),
      );
    }
  }

  List<Notice> _withNoticeRead(List<Notice> list, String id, bool isRead) {
    return list
        .map((n) => n.id == id ? n.copyWith(isRead: isRead) : n)
        .toList();
  }

  NoticeFeedbackEvent _event(NoticeFeedbackKind kind, {String? noticeId}) {
    _nextEventId++;
    return NoticeFeedbackEvent(
      id: _nextEventId,
      kind: kind,
      noticeId: noticeId,
    );
  }
}
