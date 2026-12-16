import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notice_101/features/notices/data/models/notice_dto.dart';

part 'notices_response_dto.freezed.dart';
part 'notices_response_dto.g.dart';

@freezed
abstract class NoticesResponseDto with _$NoticesResponseDto {
  const factory NoticesResponseDto({
    @JsonKey(name: 'server_time') required String serverTime,
    required List<NoticeDto> notices,
  }) = _NoticesResponseDto;

  factory NoticesResponseDto.fromJson(Map<String, dynamic> json) =>
      _$NoticesResponseDtoFromJson(json);
}
