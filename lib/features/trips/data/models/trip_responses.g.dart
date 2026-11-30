// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trip_responses.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TripResponse _$TripResponseFromJson(Map<String, dynamic> json) =>
    _TripResponse(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : TripDto.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$TripResponseToJson(_TripResponse instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data,
    };

_TripListResponse _$TripListResponseFromJson(Map<String, dynamic> json) =>
    _TripListResponse(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data:
          (json['data'] as List<dynamic>?)
              ?.map((e) => TripDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$TripListResponseToJson(_TripListResponse instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data,
    };

_JoinRequestResponse _$JoinRequestResponseFromJson(Map<String, dynamic> json) =>
    _JoinRequestResponse(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : JoinRequestDto.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$JoinRequestResponseToJson(
  _JoinRequestResponse instance,
) => <String, dynamic>{
  'success': instance.success,
  'message': instance.message,
  'data': instance.data,
};

_JoinRequestListResponse _$JoinRequestListResponseFromJson(
  Map<String, dynamic> json,
) => _JoinRequestListResponse(
  success: json['success'] as bool?,
  message: json['message'] as String?,
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => JoinRequestDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$JoinRequestListResponseToJson(
  _JoinRequestListResponse instance,
) => <String, dynamic>{
  'success': instance.success,
  'message': instance.message,
  'data': instance.data,
};

_MemberListResponse _$MemberListResponseFromJson(Map<String, dynamic> json) =>
    _MemberListResponse(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data:
          (json['data'] as List<dynamic>?)
              ?.map((e) => TripMemberDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$MemberListResponseToJson(_MemberListResponse instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data,
    };

_AcceptJoinData _$AcceptJoinDataFromJson(Map<String, dynamic> json) =>
    _AcceptJoinData(
      request: JoinRequestDto.fromJson(json['request'] as Map<String, dynamic>),
      member: TripMemberDto.fromJson(json['member'] as Map<String, dynamic>),
      trip: AcceptJoinTripSummary.fromJson(
        json['trip'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$AcceptJoinDataToJson(_AcceptJoinData instance) =>
    <String, dynamic>{
      'request': instance.request,
      'member': instance.member,
      'trip': instance.trip,
    };

_AcceptJoinTripSummary _$AcceptJoinTripSummaryFromJson(
  Map<String, dynamic> json,
) => _AcceptJoinTripSummary(
  id: (json['id'] as num).toInt(),
  memberCount: (json['memberCount'] as num).toInt(),
  seatsLeft: (json['seatsLeft'] as num).toInt(),
  capacity: (json['capacity'] as num).toInt(),
  status: json['status'] as String,
);

Map<String, dynamic> _$AcceptJoinTripSummaryToJson(
  _AcceptJoinTripSummary instance,
) => <String, dynamic>{
  'id': instance.id,
  'memberCount': instance.memberCount,
  'seatsLeft': instance.seatsLeft,
  'capacity': instance.capacity,
  'status': instance.status,
};

_AcceptJoinResponse _$AcceptJoinResponseFromJson(Map<String, dynamic> json) =>
    _AcceptJoinResponse(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : AcceptJoinData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AcceptJoinResponseToJson(_AcceptJoinResponse instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data,
    };
