import 'package:notice_101/features/notices/domain/entities/notice.dart';

enum NoticeReadFilter { all, unread }

enum NoticeCategoryFilter {
  all,
  exams,
  classes,
  general;

  NoticeCategory? get asCategory => switch (this) {
    NoticeCategoryFilter.all => null,
    NoticeCategoryFilter.exams => NoticeCategory.exams,
    NoticeCategoryFilter.classes => NoticeCategory.classes,
    NoticeCategoryFilter.general => NoticeCategory.general,
  };
}

enum NoticeErrorType {
  loadFailed,
  saveReadFailed,
  saveUnreadFailed,
  saveReadAllFailed,
}

class NoticeFailure implements Exception {
  const NoticeFailure(this.type);

  final NoticeErrorType type;

  @override
  String toString() => 'NoticeFailure($type)';
}
