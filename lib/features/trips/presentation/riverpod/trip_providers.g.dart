// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trip_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(tripApi)
final tripApiProvider = TripApiProvider._();

final class TripApiProvider
    extends $FunctionalProvider<TripApi, TripApi, TripApi>
    with $Provider<TripApi> {
  TripApiProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'tripApiProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$tripApiHash();

  @$internal
  @override
  $ProviderElement<TripApi> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  TripApi create(Ref ref) {
    return tripApi(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TripApi value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TripApi>(value),
    );
  }
}

String _$tripApiHash() => r'f45fe4407c7b6129f72f98dea5cc649e7f403fae';

@ProviderFor(tripRepository)
final tripRepositoryProvider = TripRepositoryProvider._();

final class TripRepositoryProvider
    extends $FunctionalProvider<TripRepository, TripRepository, TripRepository>
    with $Provider<TripRepository> {
  TripRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'tripRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$tripRepositoryHash();

  @$internal
  @override
  $ProviderElement<TripRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  TripRepository create(Ref ref) {
    return tripRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TripRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TripRepository>(value),
    );
  }
}

String _$tripRepositoryHash() => r'b74c2e1870fdfa846360a57758912ccb912d9cef';

@ProviderFor(discoverTrips)
final discoverTripsProvider = DiscoverTripsProvider._();

final class DiscoverTripsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<TripDto>>,
          List<TripDto>,
          FutureOr<List<TripDto>>
        >
    with $FutureModifier<List<TripDto>>, $FutureProvider<List<TripDto>> {
  DiscoverTripsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'discoverTripsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$discoverTripsHash();

  @$internal
  @override
  $FutureProviderElement<List<TripDto>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<TripDto>> create(Ref ref) {
    return discoverTrips(ref);
  }
}

String _$discoverTripsHash() => r'd6c3d4c5a8c2303c7c0dc566b1b7012be47daa65';

@ProviderFor(myTrips)
final myTripsProvider = MyTripsProvider._();

final class MyTripsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<TripDto>>,
          List<TripDto>,
          FutureOr<List<TripDto>>
        >
    with $FutureModifier<List<TripDto>>, $FutureProvider<List<TripDto>> {
  MyTripsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'myTripsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$myTripsHash();

  @$internal
  @override
  $FutureProviderElement<List<TripDto>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<TripDto>> create(Ref ref) {
    return myTrips(ref);
  }
}

String _$myTripsHash() => r'fe8fc2194727d01ffb92730096f2aaa8cdefe773';

@ProviderFor(tripDetail)
final tripDetailProvider = TripDetailFamily._();

final class TripDetailProvider
    extends
        $FunctionalProvider<
          AsyncValue<TripDetailView>,
          TripDetailView,
          FutureOr<TripDetailView>
        >
    with $FutureModifier<TripDetailView>, $FutureProvider<TripDetailView> {
  TripDetailProvider._({
    required TripDetailFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'tripDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$tripDetailHash();

  @override
  String toString() {
    return r'tripDetailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<TripDetailView> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<TripDetailView> create(Ref ref) {
    final argument = this.argument as int;
    return tripDetail(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is TripDetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$tripDetailHash() => r'bc8beb6176404f9b2ffb0f6454a24208bc9d138c';

final class TripDetailFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<TripDetailView>, int> {
  TripDetailFamily._()
    : super(
        retry: null,
        name: r'tripDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  TripDetailProvider call(int tripId) =>
      TripDetailProvider._(argument: tripId, from: this);

  @override
  String toString() => r'tripDetailProvider';
}

@ProviderFor(CreateTripController)
final createTripControllerProvider = CreateTripControllerProvider._();

final class CreateTripControllerProvider
    extends $NotifierProvider<CreateTripController, AsyncValue<TripDto?>> {
  CreateTripControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'createTripControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$createTripControllerHash();

  @$internal
  @override
  CreateTripController create() => CreateTripController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<TripDto?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<TripDto?>>(value),
    );
  }
}

String _$createTripControllerHash() =>
    r'88821139f54ba220037b1eb5012ded4a9e7d5d64';

abstract class _$CreateTripController extends $Notifier<AsyncValue<TripDto?>> {
  AsyncValue<TripDto?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<TripDto?>, AsyncValue<TripDto?>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<TripDto?>, AsyncValue<TripDto?>>,
              AsyncValue<TripDto?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(TripActionController)
final tripActionControllerProvider = TripActionControllerProvider._();

final class TripActionControllerProvider
    extends $NotifierProvider<TripActionController, AsyncValue<String?>> {
  TripActionControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'tripActionControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$tripActionControllerHash();

  @$internal
  @override
  TripActionController create() => TripActionController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<String?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<String?>>(value),
    );
  }
}

String _$tripActionControllerHash() =>
    r'3e126502e168d32ae893e46a39b3a8f1c583ce76';

abstract class _$TripActionController extends $Notifier<AsyncValue<String?>> {
  AsyncValue<String?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<String?>, AsyncValue<String?>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<String?>, AsyncValue<String?>>,
              AsyncValue<String?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
