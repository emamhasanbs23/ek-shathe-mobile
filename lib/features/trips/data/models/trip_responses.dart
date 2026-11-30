import 'package:ek_shathe_mobile/core/network/api/api_envelope.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/join_request_dto.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/trip_dto.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/trip_member_dto.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'trip_responses.freezed.dart';
part 'trip_responses.g.dart';

@freezed
abstract class TripResponse with _$TripResponse implements ApiResponse {
  const factory TripResponse({
    bool? success,
    String? message,
    TripDto? data,
  }) = _TripResponse;

  factory TripResponse.fromJson(Map<String, dynamic> json) =>
      _$TripResponseFromJson(json);
}

@freezed
abstract class TripListResponse with _$TripListResponse implements ApiResponse {
  const factory TripListResponse({
    bool? success,
    String? message,
    @Default([]) List<TripDto> data,
  }) = _TripListResponse;

  factory TripListResponse.fromJson(Map<String, dynamic> json) =>
      _$TripListResponseFromJson(json);
}

@freezed
abstract class JoinRequestResponse
    with _$JoinRequestResponse
    implements ApiResponse {
  const factory JoinRequestResponse({
    bool? success,
    String? message,
    JoinRequestDto? data,
  }) = _JoinRequestResponse;

  factory JoinRequestResponse.fromJson(Map<String, dynamic> json) =>
      _$JoinRequestResponseFromJson(json);
}

@freezed
abstract class JoinRequestListResponse
    with _$JoinRequestListResponse
    implements ApiResponse {
  const factory JoinRequestListResponse({
    bool? success,
    String? message,
    @Default([]) List<JoinRequestDto> data,
  }) = _JoinRequestListResponse;

  factory JoinRequestListResponse.fromJson(Map<String, dynamic> json) =>
      _$JoinRequestListResponseFromJson(json);
}

@freezed
abstract class MemberListResponse
    with _$MemberListResponse
    implements ApiResponse {
  const factory MemberListResponse({
    bool? success,
    String? message,
    @Default([]) List<TripMemberDto> data,
  }) = _MemberListResponse;

  factory MemberListResponse.fromJson(Map<String, dynamic> json) =>
      _$MemberListResponseFromJson(json);
}

@freezed
abstract class AcceptJoinData with _$AcceptJoinData {
  const factory AcceptJoinData({
    required JoinRequestDto request,
    required TripMemberDto member,
    required AcceptJoinTripSummary trip,
  }) = _AcceptJoinData;

  factory AcceptJoinData.fromJson(Map<String, dynamic> json) =>
      _$AcceptJoinDataFromJson(json);
}

@freezed
abstract class AcceptJoinTripSummary with _$AcceptJoinTripSummary {
  const factory AcceptJoinTripSummary({
    required int id,
    required int memberCount,
    required int seatsLeft,
    required int capacity,
    required String status,
  }) = _AcceptJoinTripSummary;

  factory AcceptJoinTripSummary.fromJson(Map<String, dynamic> json) =>
      _$AcceptJoinTripSummaryFromJson(json);
}

@freezed
abstract class AcceptJoinResponse
    with _$AcceptJoinResponse
    implements ApiResponse {
  const factory AcceptJoinResponse({
    bool? success,
    String? message,
    AcceptJoinData? data,
  }) = _AcceptJoinResponse;

  factory AcceptJoinResponse.fromJson(Map<String, dynamic> json) =>
      _$AcceptJoinResponseFromJson(json);
}
