// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'weather_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Plain client for the public weather services: no base URL and no auth
/// interceptor, so the app's tokens never leave for third parties.

@ProviderFor(weatherDio)
final weatherDioProvider = WeatherDioProvider._();

/// Plain client for the public weather services: no base URL and no auth
/// interceptor, so the app's tokens never leave for third parties.

final class WeatherDioProvider extends $FunctionalProvider<Dio, Dio, Dio>
    with $Provider<Dio> {
  /// Plain client for the public weather services: no base URL and no auth
  /// interceptor, so the app's tokens never leave for third parties.
  WeatherDioProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'weatherDioProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$weatherDioHash();

  @$internal
  @override
  $ProviderElement<Dio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Dio create(Ref ref) {
    return weatherDio(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Dio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Dio>(value),
    );
  }
}

String _$weatherDioHash() => r'7be13302f5d6e9dbf60ecbe054d5185e6123d51c';

@ProviderFor(weatherRepository)
final weatherRepositoryProvider = WeatherRepositoryProvider._();

final class WeatherRepositoryProvider
    extends
        $FunctionalProvider<
          WeatherRepository,
          WeatherRepository,
          WeatherRepository
        >
    with $Provider<WeatherRepository> {
  WeatherRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'weatherRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$weatherRepositoryHash();

  @$internal
  @override
  $ProviderElement<WeatherRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  WeatherRepository create(Ref ref) {
    return weatherRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WeatherRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WeatherRepository>(value),
    );
  }
}

String _$weatherRepositoryHash() => r'dec8795fd5ad71143669c099aa289c3a9b89d01a';

/// Current weather where the user is. Kept for the session; pull to refresh
/// on My Trips fetches it again.

@ProviderFor(currentWeather)
final currentWeatherProvider = CurrentWeatherFamily._();

/// Current weather where the user is. Kept for the session; pull to refresh
/// on My Trips fetches it again.

final class CurrentWeatherProvider
    extends
        $FunctionalProvider<
          AsyncValue<WeatherSnapshot>,
          WeatherSnapshot,
          FutureOr<WeatherSnapshot>
        >
    with $FutureModifier<WeatherSnapshot>, $FutureProvider<WeatherSnapshot> {
  /// Current weather where the user is. Kept for the session; pull to refresh
  /// on My Trips fetches it again.
  CurrentWeatherProvider._({
    required CurrentWeatherFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'currentWeatherProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$currentWeatherHash();

  @override
  String toString() {
    return r'currentWeatherProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<WeatherSnapshot> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<WeatherSnapshot> create(Ref ref) {
    final argument = this.argument as String;
    return currentWeather(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is CurrentWeatherProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$currentWeatherHash() => r'874a2b694c6f1d1b877fedc7b3a15f0ff73ef271';

/// Current weather where the user is. Kept for the session; pull to refresh
/// on My Trips fetches it again.

final class CurrentWeatherFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<WeatherSnapshot>, String> {
  CurrentWeatherFamily._()
    : super(
        retry: null,
        name: r'currentWeatherProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  /// Current weather where the user is. Kept for the session; pull to refresh
  /// on My Trips fetches it again.

  CurrentWeatherProvider call(String languageCode) =>
      CurrentWeatherProvider._(argument: languageCode, from: this);

  @override
  String toString() => r'currentWeatherProvider';
}
