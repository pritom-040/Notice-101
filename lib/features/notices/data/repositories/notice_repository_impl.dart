import 'package:dio/dio.dart';
import 'package:notice_101/features/notices/data/datasources/notice_local_storage.dart';
import 'package:notice_101/features/notices/data/models/notice_dto.dart';
import 'package:notice_101/features/notices/data/models/notices_response_dto.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/entities/notice_filter.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';

class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl({
    required Dio dio,
    required NoticeLocalStorage localStorage,
  }) : this._internal(dio, localStorage);

  NoticeRepositoryImpl._internal(this._dio, this._localStorage);

  final Dio _dio;
  final NoticeLocalStorage _localStorage;
  final Set<String> _knownNoticeIds = <String>{};

  @override
  Future<List<Notice>> fetchNotices({bool unreadOnly = false}) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/notices',
        queryParameters: unreadOnly ? const {'filter': 'unread'} : null,
      );
      final data = response.data;
      if (data == null) {
        throw const NoticeFailure(NoticeErrorType.loadFailed);
      }
      final parsed = NoticesResponseDto.fromJson(data);
      final domainList = parsed.notices.map((dto) => dto.toDomain()).toList();
      _knownNoticeIds.addAll(domainList.map((n) => n.id));
      return domainList;
    } on DioException {
      throw const NoticeFailure(NoticeErrorType.loadFailed);
    } on NoticeFailure {
      rethrow;
    } catch (_) {
      throw const NoticeFailure(NoticeErrorType.loadFailed);
    }
  }

  @override
  Future<void> markAsRead(String id) async {
    try {
      await _dio.post<Map<String, dynamic>>('/notices/$id/read');
      _knownNoticeIds.add(id);
      await _localStorage.saveReadFlag(id, true);
    } on DioException {
      throw const NoticeFailure(NoticeErrorType.saveReadFailed);
    } catch (_) {
      throw const NoticeFailure(NoticeErrorType.saveReadFailed);
    }
  }

  @override
  Future<void> markAsUnread(String id) async {
    try {
      await _dio.post<Map<String, dynamic>>('/notices/$id/unread');
      _knownNoticeIds.add(id);
      await _localStorage.saveReadFlag(id, false);
    } on DioException {
      throw const NoticeFailure(NoticeErrorType.saveUnreadFailed);
    } catch (_) {
      throw const NoticeFailure(NoticeErrorType.saveUnreadFailed);
    }
  }

  @override
  Future<int> markAllAsRead() async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/notices/read-all',
      );
      final updated = (response.data?['updated'] as int?) ?? 0;
      if (_knownNoticeIds.isNotEmpty) {
        final updates = {for (final id in _knownNoticeIds) id: true};
        await _localStorage.saveManyReadFlags(updates);
      }
      return updated;
    } on DioException {
      throw const NoticeFailure(NoticeErrorType.saveReadAllFailed);
    } catch (_) {
      throw const NoticeFailure(NoticeErrorType.saveReadAllFailed);
    }
  }
}
