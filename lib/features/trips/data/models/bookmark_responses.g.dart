// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bookmark_responses.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BookmarkStatusResponse _$BookmarkStatusResponseFromJson(
  Map<String, dynamic> json,
) => _BookmarkStatusResponse(
  success: json['success'] as bool?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : BookmarkStatus.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$BookmarkStatusResponseToJson(
  _BookmarkStatusResponse instance,
) => <String, dynamic>{
  'success': instance.success,
  'message': instance.message,
  'data': instance.data,
};

_BookmarkStatus _$BookmarkStatusFromJson(Map<String, dynamic> json) =>
    _BookmarkStatus(
      tripId: (json['tripId'] as num).toInt(),
      bookmarked: json['bookmarked'] as bool,
    );

Map<String, dynamic> _$BookmarkStatusToJson(_BookmarkStatus instance) =>
    <String, dynamic>{
      'tripId': instance.tripId,
      'bookmarked': instance.bookmarked,
    };
