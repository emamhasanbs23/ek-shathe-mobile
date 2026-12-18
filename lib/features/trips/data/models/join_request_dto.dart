import 'package:freezed_annotation/freezed_annotation.dart';

part 'join_request_dto.freezed.dart';
part 'join_request_dto.g.dart';

@freezed
abstract class JoinRequestDto with _$JoinRequestDto {
  const factory JoinRequestDto({
    required int id,
    required int tripId,
    required int userId,
    String? userName,
    String? avatarUrl,
    String? message,
    required String status,
    DateTime? decidedAt,
    int? decidedBy,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _JoinRequestDto;

  factory JoinRequestDto.fromJson(Map<String, dynamic> json) =>
      _$JoinRequestDtoFromJson(json);
}
