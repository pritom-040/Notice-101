import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notice_providers.g.dart';

@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) {
  throw UnimplementedError(
    'noticeRepositoryProvider must be overridden at app startup.',
  );
}

@Riverpod(keepAlive: true)
NoticeMockDebugControl noticeMockDebugControl(Ref ref) {
  throw UnimplementedError(
    'noticeMockDebugControlProvider must be overridden at app startup.',
  );
}
