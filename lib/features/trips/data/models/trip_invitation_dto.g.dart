// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trip_invitation_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TripInvitationDto _$TripInvitationDtoFromJson(Map<String, dynamic> json) =>
    _TripInvitationDto(
      id: (json['id'] as num).toInt(),
      tripId: (json['tripId'] as num).toInt(),
      invitedUserId: (json['invitedUserId'] as num).toInt(),
      invitedBy: (json['invitedBy'] as num).toInt(),
      userName: json['userName'] as String?,
      avatarUrl: json['avatarUrl'] as String?,
      status: json['status'] as String,
      decidedAt: json['decidedAt'] == null
          ? null
          : DateTime.parse(json['decidedAt'] as String),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$TripInvitationDtoToJson(_TripInvitationDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'tripId': instance.tripId,
      'invitedUserId': instance.invitedUserId,
      'invitedBy': instance.invitedBy,
      'userName': instance.userName,
      'avatarUrl': instance.avatarUrl,
      'status': instance.status,
      'decidedAt': instance.decidedAt?.toIso8601String(),
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

_InvitableUserDto _$InvitableUserDtoFromJson(Map<String, dynamic> json) =>
    _InvitableUserDto(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      emailMasked: json['emailMasked'] as String?,
      avatarUrl: json['avatarUrl'] as String?,
      invitationStatus: json['invitationStatus'] as String?,
    );

Map<String, dynamic> _$InvitableUserDtoToJson(_InvitableUserDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'emailMasked': instance.emailMasked,
      'avatarUrl': instance.avatarUrl,
      'invitationStatus': instance.invitationStatus,
    };
