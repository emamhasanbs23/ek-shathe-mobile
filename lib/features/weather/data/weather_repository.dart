import 'package:dio/dio.dart';
import 'package:ek_shathe_mobile/core/logger/app_logger.dart';
import 'package:ek_shathe_mobile/features/weather/domain/weather_snapshot.dart';
import 'package:geolocator/geolocator.dart';

/// Thrown when neither the device nor the network could tell where the user
/// is, or the weather service failed.
class WeatherUnavailable implements Exception {
  const WeatherUnavailable(this.reason);

  final String reason;

  @override
  String toString() => 'WeatherUnavailable: $reason';
}

/// Looks up where the user is and the weather there, using two free,
/// keyless services:
/// - BigDataCloud's client reverse geocoder for the place name (and, when
///   location permission is refused, an approximate position from the
///   network address);
/// - Open-Meteo for the current weather and today's high and low.
class WeatherRepository {
  WeatherRepository(this._dio);

  final Dio _dio;

  static const _geocodeUrl =
      'https://api.bigdatacloud.net/data/reverse-geocode-client';
  static const _forecastUrl = 'https://api.open-meteo.com/v1/forecast';

  Future<WeatherSnapshot> currentWeather({String languageCode = 'en'}) async {
    final place = await _locate(languageCode);
    final response = await _dio.get<Map<String, dynamic>>(
      _forecastUrl,
      queryParameters: {
        'latitude': place.latitude,
        'longitude': place.longitude,
        'current':
            'temperature_2m,apparent_temperature,relative_humidity_2m,'
            'weather_code,wind_speed_10m,is_day',
        'daily': 'temperature_2m_max,temperature_2m_min',
        'timezone': 'auto',
        'forecast_days': 1,
      },
    );
    final data = response.data;
    final current = data?['current'] as Map<String, dynamic>?;
    final daily = data?['daily'] as Map<String, dynamic>?;
    if (current == null || daily == null) {
      throw const WeatherUnavailable('Malformed forecast response');
    }

    double number(Object? value) => (value! as num).toDouble();
    double firstOf(String key) => number((daily[key] as List<dynamic>).first);

    return WeatherSnapshot(
      placeName: place.name,
      temperature: number(current['temperature_2m']),
      feelsLike: number(current['apparent_temperature']),
      high: firstOf('temperature_2m_max'),
      low: firstOf('temperature_2m_min'),
      humidity: number(current['relative_humidity_2m']).round(),
      windKmh: number(current['wind_speed_10m']),
      condition: WeatherCondition.fromWmoCode(
        (current['weather_code']! as num).toInt(),
      ),
      isDay: current['is_day'] == 1,
    );
  }

  /// Device position when allowed, else the network's approximate one; the
  /// place name comes from the same lookup.
  Future<_Place> _locate(String languageCode) async {
    final position = await _devicePosition();

    Map<String, dynamic>? geo;
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        _geocodeUrl,
        queryParameters: {
          if (position != null) ...{
            'latitude': position.latitude,
            'longitude': position.longitude,
          },
          'localityLanguage': languageCode,
        },
      );
      geo = response.data;
    } on DioException catch (error) {
      AppLogger.w('Weather place lookup failed: ${error.message}');
      // With a device position the weather still works without a name.
      if (position == null) rethrow;
    }

    final latitude = position?.latitude ?? (geo?['latitude'] as num?);
    final longitude = position?.longitude ?? (geo?['longitude'] as num?);
    if (latitude == null || longitude == null) {
      throw const WeatherUnavailable('No location');
    }

    String? nonEmpty(Object? value) =>
        value is String && value.trim().isNotEmpty ? value.trim() : null;

    return _Place(
      latitude: latitude.toDouble(),
      longitude: longitude.toDouble(),
      name:
          nonEmpty(geo?['city']) ??
          nonEmpty(geo?['locality']) ??
          nonEmpty(geo?['principalSubdivision']),
    );
  }

  /// Approximate device position, or null if location is off, permission
  /// is refused, or it takes too long. Asks for permission once.
  Future<Position?> _devicePosition() async {
    try {
      if (!await Geolocator.isLocationServiceEnabled()) return null;

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever ||
          permission == LocationPermission.unableToDetermine) {
        return null;
      }

      // A recent fix is plenty for weather and returns at once.
      final last = await Geolocator.getLastKnownPosition();
      if (last != null) return last;

      return await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.low,
          timeLimit: Duration(seconds: 8),
        ),
      );
    } on Object catch (error) {
      AppLogger.w('Weather: device location unavailable ($error)');
      return null;
    }
  }
}

class _Place {
  const _Place({
    required this.latitude,
    required this.longitude,
    required this.name,
  });

  final double latitude;
  final double longitude;
  final String? name;
}
