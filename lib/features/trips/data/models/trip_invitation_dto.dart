import 'package:freezed_annotation/freezed_annotation.dart';

part 'trip_invitation_dto.freezed.dart';
part 'trip_invitation_dto.g.dart';

/// An organizer's invitation for a user to join a trip.
/// `status`: PENDING | ACCEPTED | DECLINED | CANCELLED.
@freezed
abstract class TripInvitationDto with _$TripInvitationDto {
  const factory TripInvitationDto({
    required int id,
    required int tripId,
    required int invitedUserId,
    required int invitedBy,
    String? userName,
    String? avatarUrl,
    required String status,
    DateTime? decidedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _TripInvitationDto;

  factory TripInvitationDto.fromJson(Map<String, dynamic> json) =>
      _$TripInvitationDtoFromJson(json);
}

/// A user the organizer can invite (search result). The email is masked by
/// the API. [invitationStatus] is `PENDING` when already invited.
@freezed
abstract class InvitableUserDto with _$InvitableUserDto {
  const factory InvitableUserDto({
    required int id,
    required String name,
    String? emailMasked,
    String? avatarUrl,
    String? invitationStatus,
  }) = _InvitableUserDto;

  factory InvitableUserDto.fromJson(Map<String, dynamic> json) =>
      _$InvitableUserDtoFromJson(json);
}
