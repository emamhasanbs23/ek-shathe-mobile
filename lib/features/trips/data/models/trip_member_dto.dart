import 'package:freezed_annotation/freezed_annotation.dart';

part 'trip_member_dto.freezed.dart';
part 'trip_member_dto.g.dart';

@freezed
abstract class TripMemberDto with _$TripMemberDto {
  const factory TripMemberDto({
    required int id,
    required int tripId,
    required int userId,
    String? userName,
    String? avatarUrl,
    required String role,
    required String status,
    DateTime? joinedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _TripMemberDto;

  factory TripMemberDto.fromJson(Map<String, dynamic> json) =>
      _$TripMemberDtoFromJson(json);
}
