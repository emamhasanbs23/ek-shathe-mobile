// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'join_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_JoinRequestDto _$JoinRequestDtoFromJson(Map<String, dynamic> json) =>
    _JoinRequestDto(
      id: (json['id'] as num).toInt(),
      tripId: (json['tripId'] as num).toInt(),
      userId: (json['userId'] as num).toInt(),
      userName: json['userName'] as String?,
      avatarUrl: json['avatarUrl'] as String?,
      message: json['message'] as String?,
      status: json['status'] as String,
      decidedAt: json['decidedAt'] == null
          ? null
          : DateTime.parse(json['decidedAt'] as String),
      decidedBy: (json['decidedBy'] as num?)?.toInt(),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$JoinRequestDtoToJson(_JoinRequestDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'tripId': instance.tripId,
      'userId': instance.userId,
      'userName': instance.userName,
      'avatarUrl': instance.avatarUrl,
      'message': instance.message,
      'status': instance.status,
      'decidedAt': instance.decidedAt?.toIso8601String(),
      'decidedBy': instance.decidedBy,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
