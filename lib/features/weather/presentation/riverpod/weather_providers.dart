import 'package:dio/dio.dart';
import 'package:ek_shathe_mobile/features/weather/data/weather_repository.dart';
import 'package:ek_shathe_mobile/features/weather/domain/weather_snapshot.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'weather_providers.g.dart';

/// Plain client for the public weather services: no base URL and no auth
/// interceptor, so the app's tokens never leave for third parties.
@Riverpod(keepAlive: true)
Dio weatherDio(Ref ref) {
  final dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: const {'Accept': 'application/json'},
    ),
  );
  ref.onDispose(dio.close);
  return dio;
}

@Riverpod(keepAlive: true)
WeatherRepository weatherRepository(Ref ref) =>
    WeatherRepository(ref.watch(weatherDioProvider));

/// Current weather where the user is. Kept for the session; pull to refresh
/// on My Trips fetches it again.
@Riverpod(keepAlive: true)
Future<WeatherSnapshot> currentWeather(Ref ref, String languageCode) {
  return ref
      .watch(weatherRepositoryProvider)
      .currentWeather(languageCode: languageCode);
}
