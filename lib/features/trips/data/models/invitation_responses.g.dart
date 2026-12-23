// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invitation_responses.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateInvitationRequest _$CreateInvitationRequestFromJson(
  Map<String, dynamic> json,
) => _CreateInvitationRequest(userId: (json['userId'] as num).toInt());

Map<String, dynamic> _$CreateInvitationRequestToJson(
  _CreateInvitationRequest instance,
) => <String, dynamic>{'userId': instance.userId};

_InvitationResponse _$InvitationResponseFromJson(Map<String, dynamic> json) =>
    _InvitationResponse(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : TripInvitationDto.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$InvitationResponseToJson(_InvitationResponse instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data,
    };

_InvitationListResponse _$InvitationListResponseFromJson(
  Map<String, dynamic> json,
) => _InvitationListResponse(
  success: json['success'] as bool?,
  message: json['message'] as String?,
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => TripInvitationDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$InvitationListResponseToJson(
  _InvitationListResponse instance,
) => <String, dynamic>{
  'success': instance.success,
  'message': instance.message,
  'data': instance.data,
};

_InvitableUserListResponse _$InvitableUserListResponseFromJson(
  Map<String, dynamic> json,
) => _InvitableUserListResponse(
  success: json['success'] as bool?,
  message: json['message'] as String?,
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => InvitableUserDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$InvitableUserListResponseToJson(
  _InvitableUserListResponse instance,
) => <String, dynamic>{
  'success': instance.success,
  'message': instance.message,
  'data': instance.data,
};

_AcceptInvitationData _$AcceptInvitationDataFromJson(
  Map<String, dynamic> json,
) => _AcceptInvitationData(
  invitation: TripInvitationDto.fromJson(
    json['invitation'] as Map<String, dynamic>,
  ),
  trip: AcceptJoinTripSummary.fromJson(json['trip'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AcceptInvitationDataToJson(
  _AcceptInvitationData instance,
) => <String, dynamic>{
  'invitation': instance.invitation,
  'trip': instance.trip,
};

_AcceptInvitationResponse _$AcceptInvitationResponseFromJson(
  Map<String, dynamic> json,
) => _AcceptInvitationResponse(
  success: json['success'] as bool?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : AcceptInvitationData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AcceptInvitationResponseToJson(
  _AcceptInvitationResponse instance,
) => <String, dynamic>{
  'success': instance.success,
  'message': instance.message,
  'data': instance.data,
};
