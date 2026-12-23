import 'package:ek_shathe_mobile/l10n/generated/app_localizations.dart';

/// "Good morning" from 5:00, "Good afternoon" from 12:00 and "Good evening"
/// from 17:00, by the phone's local time.
String timeOfDayGreeting(AppLocalizations l, DateTime now) {
  final hour = now.hour;
  if (hour >= 5 && hour < 12) return l.homeGoodMorning;
  if (hour >= 12 && hour < 17) return l.homeGoodAfternoon;
  return l.homeGoodEvening;
}

/// First word of [name], or null when it is blank.
String? firstNameOf(String? name) {
  final trimmed = name?.trim();
  if (trimmed == null || trimmed.isEmpty) return null;
  return trimmed.split(RegExp(r'\s+')).first;
}
