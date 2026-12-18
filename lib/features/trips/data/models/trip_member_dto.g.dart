// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trip_member_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TripMemberDto _$TripMemberDtoFromJson(Map<String, dynamic> json) =>
    _TripMemberDto(
      id: (json['id'] as num).toInt(),
      tripId: (json['tripId'] as num).toInt(),
      userId: (json['userId'] as num).toInt(),
      userName: json['userName'] as String?,
      avatarUrl: json['avatarUrl'] as String?,
      role: json['role'] as String,
      status: json['status'] as String,
      joinedAt: json['joinedAt'] == null
          ? null
          : DateTime.parse(json['joinedAt'] as String),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$TripMemberDtoToJson(_TripMemberDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'tripId': instance.tripId,
      'userId': instance.userId,
      'userName': instance.userName,
      'avatarUrl': instance.avatarUrl,
      'role': instance.role,
      'status': instance.status,
      'joinedAt': instance.joinedAt?.toIso8601String(),
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
