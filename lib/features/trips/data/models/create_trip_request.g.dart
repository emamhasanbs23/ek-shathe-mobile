// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_trip_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateTripRequest _$CreateTripRequestFromJson(Map<String, dynamic> json) =>
    _CreateTripRequest(
      destination: json['destination'] as String,
      startDate: json['startDate'] as String,
      endDate: json['endDate'] as String,
      capacity: (json['capacity'] as num).toInt(),
      title: json['title'] as String?,
      description: json['description'] as String?,
      origin: json['origin'] as String?,
    );

Map<String, dynamic> _$CreateTripRequestToJson(_CreateTripRequest instance) =>
    <String, dynamic>{
      'destination': instance.destination,
      'startDate': instance.startDate,
      'endDate': instance.endDate,
      'capacity': instance.capacity,
      'title': instance.title,
      'description': instance.description,
      'origin': instance.origin,
    };
