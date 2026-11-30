import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_trip_request.freezed.dart';
part 'create_trip_request.g.dart';

@freezed
abstract class CreateTripRequest with _$CreateTripRequest {
  const factory CreateTripRequest({
    required String destination,
    required String startDate,
    required String endDate,
    required int capacity,
    String? title,
    String? description,
    String? origin,
  }) = _CreateTripRequest;

  factory CreateTripRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateTripRequestFromJson(json);
}
