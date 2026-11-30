import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_trip_status_request.freezed.dart';
part 'update_trip_status_request.g.dart';

@freezed
abstract class UpdateTripStatusRequest with _$UpdateTripStatusRequest {
  const factory UpdateTripStatusRequest({
    required String status,
  }) = _UpdateTripStatusRequest;

  factory UpdateTripStatusRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateTripStatusRequestFromJson(json);
}
