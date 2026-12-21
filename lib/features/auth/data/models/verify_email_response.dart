import 'package:ek_shathe_mobile/core/network/api/api_envelope.dart';
import 'package:ek_shathe_mobile/features/auth/data/models/auth_user_dto.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'verify_email_response.freezed.dart';
part 'verify_email_response.g.dart';

/// Verify-email succeeds with the user plus a token pair (signs the user in).
@freezed
abstract class VerifyEmailResponse
    with _$VerifyEmailResponse
    implements ApiResponse {
  const factory VerifyEmailResponse({
    bool? success,
    String? message,
    VerifyEmailData? data,
  }) = _VerifyEmailResponse;

  factory VerifyEmailResponse.fromJson(Map<String, dynamic> json) =>
      _$VerifyEmailResponseFromJson(json);
}

@freezed
abstract class VerifyEmailData with _$VerifyEmailData {
  const factory VerifyEmailData({
    required AuthUserDto user,
    required String accessToken,
    required String refreshToken,
  }) = _VerifyEmailData;

  factory VerifyEmailData.fromJson(Map<String, dynamic> json) =>
      _$VerifyEmailDataFromJson(json);
}
