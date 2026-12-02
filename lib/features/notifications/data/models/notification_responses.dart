import 'package:ek_shathe_mobile/core/network/api/api_envelope.dart';
import 'package:ek_shathe_mobile/features/notifications/data/models/notification_dto.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_responses.freezed.dart';
part 'notification_responses.g.dart';

@freezed
abstract class NotificationListResponse
    with _$NotificationListResponse
    implements ApiResponse {
  const factory NotificationListResponse({
    bool? success,
    String? message,
    @Default([]) List<NotificationDto> data,
  }) = _NotificationListResponse;

  factory NotificationListResponse.fromJson(Map<String, dynamic> json) =>
      _$NotificationListResponseFromJson(json);
}

@freezed
abstract class NotificationResponse
    with _$NotificationResponse
    implements ApiResponse {
  const factory NotificationResponse({
    bool? success,
    String? message,
    NotificationDto? data,
  }) = _NotificationResponse;

  factory NotificationResponse.fromJson(Map<String, dynamic> json) =>
      _$NotificationResponseFromJson(json);
}

@freezed
abstract class UnreadCountResponse
    with _$UnreadCountResponse
    implements ApiResponse {
  const factory UnreadCountResponse({
    bool? success,
    String? message,
    UnreadCountDto? data,
  }) = _UnreadCountResponse;

  factory UnreadCountResponse.fromJson(Map<String, dynamic> json) =>
      _$UnreadCountResponseFromJson(json);
}

@freezed
abstract class MarkAllReadResponse
    with _$MarkAllReadResponse
    implements ApiResponse {
  const factory MarkAllReadResponse({
    bool? success,
    String? message,
    MarkAllReadDto? data,
  }) = _MarkAllReadResponse;

  factory MarkAllReadResponse.fromJson(Map<String, dynamic> json) =>
      _$MarkAllReadResponseFromJson(json);
}
