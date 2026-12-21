import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/network/api/api_response_utils.dart';
import 'package:ek_shathe_mobile/core/router/app_routes.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('failureFromParsedEnvelope', () {
    test('EMAIL_NOT_VERIFIED maps to EmailNotVerifiedFailure', () {
      final failure = failureFromParsedEnvelope(
        parseApiEnvelope({
          'success': false,
          'message': 'Please verify your email before logging in',
          'code': 'EMAIL_NOT_VERIFIED',
          'errors': <dynamic>[],
        }),
      );
      expect(failure, isA<EmailNotVerifiedFailure>());
    });

    test('other error codes stay ApiFailure with the server message', () {
      final failure = failureFromParsedEnvelope(
        parseApiEnvelope({
          'success': false,
          'message': 'Invalid or expired verification code',
          'code': 'INVALID_OTP',
        }),
      );
      expect(failure, isA<ApiFailure>());
      expect(failure!.message, 'Invalid or expired verification code');
    });
  });

  test('verifyEmailPath encodes the email and resend flag', () {
    expect(
      AppRoutePaths.verifyEmailPath('a+b@x.com', resend: true),
      '/verify-email?email=a%2Bb%40x.com&resend=1',
    );
    expect(
      AppRoutePaths.verifyEmailPath('a@x.com'),
      '/verify-email?email=a%40x.com',
    );
  });
}
