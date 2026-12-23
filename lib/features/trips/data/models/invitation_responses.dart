import 'package:ek_shathe_mobile/core/network/api/api_envelope.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/trip_invitation_dto.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/trip_responses.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'invitation_responses.freezed.dart';
part 'invitation_responses.g.dart';

/// Body of `POST /trips/:tripId/invitations`.
@freezed
abstract class CreateInvitationRequest with _$CreateInvitationRequest {
  const factory CreateInvitationRequest({required int userId}) =
      _CreateInvitationRequest;

  factory CreateInvitationRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateInvitationRequestFromJson(json);
}

/// A single invitation; `data` is null when there is none (`/me`).
@freezed
abstract class InvitationResponse
    with _$InvitationResponse
    implements ApiResponse {
  const factory InvitationResponse({
    bool? success,
    String? message,
    TripInvitationDto? data,
  }) = _InvitationResponse;

  factory InvitationResponse.fromJson(Map<String, dynamic> json) =>
      _$InvitationResponseFromJson(json);
}

@freezed
abstract class InvitationListResponse
    with _$InvitationListResponse
    implements ApiResponse {
  const factory InvitationListResponse({
    bool? success,
    String? message,
    @Default([]) List<TripInvitationDto> data,
  }) = _InvitationListResponse;

  factory InvitationListResponse.fromJson(Map<String, dynamic> json) =>
      _$InvitationListResponseFromJson(json);
}

@freezed
abstract class InvitableUserListResponse
    with _$InvitableUserListResponse
    implements ApiResponse {
  const factory InvitableUserListResponse({
    bool? success,
    String? message,
    @Default([]) List<InvitableUserDto> data,
  }) = _InvitableUserListResponse;

  factory InvitableUserListResponse.fromJson(Map<String, dynamic> json) =>
      _$InvitableUserListResponseFromJson(json);
}

@freezed
abstract class AcceptInvitationData with _$AcceptInvitationData {
  const factory AcceptInvitationData({
    required TripInvitationDto invitation,
    required AcceptJoinTripSummary trip,
  }) = _AcceptInvitationData;

  factory AcceptInvitationData.fromJson(Map<String, dynamic> json) =>
      _$AcceptInvitationDataFromJson(json);
}

@freezed
abstract class AcceptInvitationResponse
    with _$AcceptInvitationResponse
    implements ApiResponse {
  const factory AcceptInvitationResponse({
    bool? success,
    String? message,
    AcceptInvitationData? data,
  }) = _AcceptInvitationResponse;

  factory AcceptInvitationResponse.fromJson(Map<String, dynamic> json) =>
      _$AcceptInvitationResponseFromJson(json);
}
