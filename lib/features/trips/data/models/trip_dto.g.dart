// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trip_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TripDto _$TripDtoFromJson(Map<String, dynamic> json) => _TripDto(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String?,
  description: json['description'] as String?,
  origin: json['origin'] as String?,
  destination: json['destination'] as String,
  startDate: DateTime.parse(json['startDate'] as String),
  endDate: DateTime.parse(json['endDate'] as String),
  capacity: (json['capacity'] as num).toInt(),
  organizerId: (json['organizerId'] as num).toInt(),
  status: json['status'] as String,
  memberCount: (json['memberCount'] as num).toInt(),
  seatsLeft: (json['seatsLeft'] as num).toInt(),
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
  joinRequestStatus: json['joinRequestStatus'] as String?,
);

Map<String, dynamic> _$TripDtoToJson(_TripDto instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'description': instance.description,
  'origin': instance.origin,
  'destination': instance.destination,
  'startDate': instance.startDate.toIso8601String(),
  'endDate': instance.endDate.toIso8601String(),
  'capacity': instance.capacity,
  'organizerId': instance.organizerId,
  'status': instance.status,
  'memberCount': instance.memberCount,
  'seatsLeft': instance.seatsLeft,
  'createdAt': instance.createdAt?.toIso8601String(),
  'updatedAt': instance.updatedAt?.toIso8601String(),
  'joinRequestStatus': instance.joinRequestStatus,
};
