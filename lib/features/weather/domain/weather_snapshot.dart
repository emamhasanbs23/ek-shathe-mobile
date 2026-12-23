/// Broad sky condition, grouped from WMO weather codes.
enum WeatherCondition {
  clear,
  partlyCloudy,
  cloudy,
  fog,
  drizzle,
  rain,
  snow,
  thunderstorm;

  /// Maps a WMO weather code (as Open-Meteo returns it) to a condition.
  static WeatherCondition fromWmoCode(int code) => switch (code) {
    0 => clear,
    1 || 2 => partlyCloudy,
    3 => cloudy,
    45 || 48 => fog,
    >= 51 && <= 57 => drizzle,
    >= 61 && <= 67 || >= 80 && <= 82 => rain,
    >= 71 && <= 77 || 85 || 86 => snow,
    >= 95 && <= 99 => thunderstorm,
    _ => cloudy,
  };
}

/// Current weather where the user is, for the home weather card.
class WeatherSnapshot {
  const WeatherSnapshot({
    required this.temperature,
    required this.feelsLike,
    required this.high,
    required this.low,
    required this.humidity,
    required this.windKmh,
    required this.condition,
    required this.isDay,
    this.placeName,
  });

  /// City or area name; null when it could not be looked up.
  final String? placeName;

  /// Degrees Celsius.
  final double temperature;
  final double feelsLike;
  final double high;
  final double low;

  /// Relative humidity, 0–100.
  final int humidity;
  final double windKmh;
  final WeatherCondition condition;
  final bool isDay;
}
