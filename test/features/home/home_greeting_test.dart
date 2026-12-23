import 'package:ek_shathe_mobile/features/trips/presentation/widgets/home_greeting.dart';
import 'package:ek_shathe_mobile/features/weather/domain/weather_snapshot.dart';
import 'package:ek_shathe_mobile/l10n/generated/app_localizations_en.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final l = AppLocalizationsEn();
  DateTime at(int hour) => DateTime(2026, 12, 22, hour, 30);

  test('greeting follows the time of day', () {
    expect(timeOfDayGreeting(l, at(5)), 'Good morning');
    expect(timeOfDayGreeting(l, at(11)), 'Good morning');
    expect(timeOfDayGreeting(l, at(12)), 'Good afternoon');
    expect(timeOfDayGreeting(l, at(16)), 'Good afternoon');
    expect(timeOfDayGreeting(l, at(17)), 'Good evening');
    expect(timeOfDayGreeting(l, at(23)), 'Good evening');
    expect(timeOfDayGreeting(l, at(2)), 'Good evening');
  });

  test('first name is the first word, or null when blank', () {
    expect(firstNameOf('  Ayesha Rahman '), 'Ayesha');
    expect(firstNameOf('   '), isNull);
    expect(firstNameOf(null), isNull);
  });

  test('WMO codes map to conditions', () {
    expect(WeatherCondition.fromWmoCode(0), WeatherCondition.clear);
    expect(WeatherCondition.fromWmoCode(2), WeatherCondition.partlyCloudy);
    expect(WeatherCondition.fromWmoCode(3), WeatherCondition.cloudy);
    expect(WeatherCondition.fromWmoCode(45), WeatherCondition.fog);
    expect(WeatherCondition.fromWmoCode(53), WeatherCondition.drizzle);
    expect(WeatherCondition.fromWmoCode(63), WeatherCondition.rain);
    expect(WeatherCondition.fromWmoCode(81), WeatherCondition.rain);
    expect(WeatherCondition.fromWmoCode(75), WeatherCondition.snow);
    expect(WeatherCondition.fromWmoCode(86), WeatherCondition.snow);
    expect(WeatherCondition.fromWmoCode(95), WeatherCondition.thunderstorm);
  });
}
