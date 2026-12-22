import 'package:ek_shathe_mobile/core/validation/email_validator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('accepts normal addresses', () {
    for (final email in [
      'emam@yopmail.com',
      'first.last@example.co.uk',
      'user+tag@gmail.com',
      'a_b-c%d@sub-domain.example.org',
      '  padded@example.com  ', // trimmed
      'UPPER@EXAMPLE.COM',
    ]) {
      expect(isValidEmail(email), isTrue, reason: email);
    }
  });

  test('rejects malformed addresses', () {
    for (final email in [
      '',
      'plainaddress',
      '@example.com',
      'user@',
      'user@example',
      'user@example.c',
      'user@@example.com',
      'user name@example.com',
      'user@exa mple.com',
      '.user@example.com',
      'user.@example.com',
      'us..er@example.com',
      'user@-example.com',
      'user@example-.com',
      'user@example..com',
      'user@example.123',
      '${'a' * 250}@example.com', // over 255 chars
    ]) {
      expect(isValidEmail(email), isFalse, reason: email);
    }
  });
}
