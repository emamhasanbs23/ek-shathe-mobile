import 'package:freezed_annotation/freezed_annotation.dart';

part 'trip_dto.freezed.dart';
part 'trip_dto.g.dart';

@freezed
abstract class TripDto with _$TripDto {
  const factory TripDto({
    required int id,
    String? title,
    String? description,
    String? origin,
    required String destination,
    required DateTime startDate,
    required DateTime endDate,
    required int capacity,
    required int organizerId,
    required String status,
    required int memberCount,
    required int seatsLeft,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _TripDto;

  factory TripDto.fromJson(Map<String, dynamic> json) =>
      _$TripDtoFromJson(json);
}
