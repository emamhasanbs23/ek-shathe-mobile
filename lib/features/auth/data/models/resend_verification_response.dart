import 'package:ek_shathe_mobile/core/network/api/api_envelope.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'resend_verification_response.freezed.dart';
part 'resend_verification_response.g.dart';

@freezed
abstract class ResendVerificationResponse
    with _$ResendVerificationResponse
    implements ApiResponse {
  const factory ResendVerificationResponse({
    bool? success,
    String? message,
    Object? data,
  }) = _ResendVerificationResponse;

  factory ResendVerificationResponse.fromJson(Map<String, dynamic> json) =>
      _$ResendVerificationResponseFromJson(json);
}
