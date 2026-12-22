import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:flutter/widgets.dart';

/// Max length the backend accepts for an email (users.email is 255).
const _maxEmailLength = 255;

// Local part: letters, digits and . _ % + - (no leading, trailing or double
// dot). Domain: dot-separated labels of letters/digits/hyphens that don't
// start or end with a hyphen, ending in a letters-only TLD of 2+ chars.
final _emailPattern = RegExp(
  r'^[A-Za-z0-9_%+-]+(\.[A-Za-z0-9_%+-]+)*'
  r'@([A-Za-z0-9]([A-Za-z0-9-]*[A-Za-z0-9])?\.)+[A-Za-z]{2,}$',
);

/// Whether [value] (trimmed) looks like a deliverable email address.
bool isValidEmail(String value) {
  final email = value.trim();
  return email.length <= _maxEmailLength && _emailPattern.hasMatch(email);
}

/// Form validator for email fields: required, then format.
FormFieldValidator<String> emailValidator(BuildContext context) {
  final language = context.language;
  return (value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) return language.loginEmailRequired;
    if (!isValidEmail(email)) return language.authEmailInvalid;
    return null;
  };
}
