import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_dto.freezed.dart';
part 'notification_dto.g.dart';

@freezed
abstract class NotificationDto with _$NotificationDto {
  const factory NotificationDto({
    required int id,
    required int userId,
    required int tripId,
    required String type,
    required String title,
    required String body,
    DateTime? readAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _NotificationDto;

  factory NotificationDto.fromJson(Map<String, dynamic> json) =>
      _$NotificationDtoFromJson(json);
}

@freezed
abstract class UnreadCountDto with _$UnreadCountDto {
  const factory UnreadCountDto({required int count}) = _UnreadCountDto;

  factory UnreadCountDto.fromJson(Map<String, dynamic> json) =>
      _$UnreadCountDtoFromJson(json);
}

@freezed
abstract class MarkAllReadDto with _$MarkAllReadDto {
  const factory MarkAllReadDto({required int updated}) = _MarkAllReadDto;

  factory MarkAllReadDto.fromJson(Map<String, dynamic> json) =>
      _$MarkAllReadDtoFromJson(json);
}
