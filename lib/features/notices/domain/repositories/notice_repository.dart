import 'package:notice_101/features/notices/domain/entities/notice.dart';

abstract interface class NoticeRepository {
  Future<List<Notice>> fetchNotices({bool unreadOnly = false});

  Future<void> markAsRead(String id);

  Future<void> markAsUnread(String id);

  Future<int> markAllAsRead();
}

/// Deterministic mock controls exposed cleanly to the presentation debug sheet
/// without leaking data-layer implementation details.
abstract interface class NoticeMockDebugControl {
  bool get failNextLoadOnce;
  set failNextLoadOnce(bool value);

  bool get failNextSaveOnce;
  set failNextSaveOnce(bool value);

  bool get simulateEmptyOnce;
  set simulateEmptyOnce(bool value);

  Future<void> resetAllReadStates();
}
