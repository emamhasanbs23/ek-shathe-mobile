import 'package:ek_shathe_mobile/core/network/api/api_envelope.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'verify_reset_code_response.freezed.dart';
part 'verify_reset_code_response.g.dart';

/// A correct reset code is exchanged for a short-lived, single-use token.
@freezed
abstract class VerifyResetCodeResponse
    with _$VerifyResetCodeResponse
    implements ApiResponse {
  const factory VerifyResetCodeResponse({
    bool? success,
    String? message,
    VerifyResetCodeData? data,
  }) = _VerifyResetCodeResponse;

  factory VerifyResetCodeResponse.fromJson(Map<String, dynamic> json) =>
      _$VerifyResetCodeResponseFromJson(json);
}

@freezed
abstract class VerifyResetCodeData with _$VerifyResetCodeData {
  const factory VerifyResetCodeData({required String resetToken}) =
      _VerifyResetCodeData;

  factory VerifyResetCodeData.fromJson(Map<String, dynamic> json) =>
      _$VerifyResetCodeDataFromJson(json);
}
