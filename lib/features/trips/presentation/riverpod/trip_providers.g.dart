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

/// Current Discover search criteria. [discoverTripsProvider] reacts to it.

@ProviderFor(DiscoverFilter)
final discoverFilterProvider = DiscoverFilterProvider._();

/// Current Discover search criteria. [discoverTripsProvider] reacts to it.
final class DiscoverFilterProvider
    extends $NotifierProvider<DiscoverFilter, TripFilter> {
  /// Current Discover search criteria. [discoverTripsProvider] reacts to it.
  DiscoverFilterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'discoverFilterProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$discoverFilterHash();

  @$internal
  @override
  DiscoverFilter create() => DiscoverFilter();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TripFilter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TripFilter>(value),
    );
  }
}

String _$discoverFilterHash() => r'573e549a7dcb14358d3d755dda72192f287da50c';

/// Current Discover search criteria. [discoverTripsProvider] reacts to it.

abstract class _$DiscoverFilter extends $Notifier<TripFilter> {
  TripFilter build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<TripFilter, TripFilter>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<TripFilter, TripFilter>,
              TripFilter,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Current My Trips keyword. [myTripsProvider] reacts to it.

@ProviderFor(MyTripsQuery)
final myTripsQueryProvider = MyTripsQueryProvider._();

/// Current My Trips keyword. [myTripsProvider] reacts to it.
final class MyTripsQueryProvider
    extends $NotifierProvider<MyTripsQuery, String> {
  /// Current My Trips keyword. [myTripsProvider] reacts to it.
  MyTripsQueryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'myTripsQueryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$myTripsQueryHash();

  @$internal
  @override
  MyTripsQuery create() => MyTripsQuery();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$myTripsQueryHash() => r'578fedb989c2cba9ca52b97c485e5bc5611b06fd';

/// Current My Trips keyword. [myTripsProvider] reacts to it.

abstract class _$MyTripsQuery extends $Notifier<String> {
  String build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<String, String>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String, String>,
              String,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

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

String _$discoverTripsHash() => r'f4d885a06ca79635ed9e8ed96b575af941cc88ea';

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

String _$myTripsHash() => r'e3fa49037e6ec0df182d62f598367086ec2d6719';

/// Every trip the user is a member of, unfiltered (the search on the
/// My trips screen does not narrow it). The Home tab picks its open trips
/// from this.

@ProviderFor(homeTrips)
final homeTripsProvider = HomeTripsProvider._();

/// Every trip the user is a member of, unfiltered (the search on the
/// My trips screen does not narrow it). The Home tab picks its open trips
/// from this.

final class HomeTripsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<TripDto>>,
          List<TripDto>,
          FutureOr<List<TripDto>>
        >
    with $FutureModifier<List<TripDto>>, $FutureProvider<List<TripDto>> {
  /// Every trip the user is a member of, unfiltered (the search on the
  /// My trips screen does not narrow it). The Home tab picks its open trips
  /// from this.
  HomeTripsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'homeTripsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$homeTripsHash();

  @$internal
  @override
  $FutureProviderElement<List<TripDto>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<TripDto>> create(Ref ref) {
    return homeTrips(ref);
  }
}

String _$homeTripsHash() => r'21ba38eef3c4d94d246ebb77ecb405ef9ad4f96a';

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

String _$tripDetailHash() => r'a21cc2ce86e1d26d55fbd1b8c74e5c2e0417cfa5';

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

/// Organizer's invite picker: users matching [query] who are not on the trip
/// yet. Fewer than 2 characters returns nothing without calling the API.

@ProviderFor(invitableUsers)
final invitableUsersProvider = InvitableUsersFamily._();

/// Organizer's invite picker: users matching [query] who are not on the trip
/// yet. Fewer than 2 characters returns nothing without calling the API.

final class InvitableUsersProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<InvitableUserDto>>,
          List<InvitableUserDto>,
          FutureOr<List<InvitableUserDto>>
        >
    with
        $FutureModifier<List<InvitableUserDto>>,
        $FutureProvider<List<InvitableUserDto>> {
  /// Organizer's invite picker: users matching [query] who are not on the trip
  /// yet. Fewer than 2 characters returns nothing without calling the API.
  InvitableUsersProvider._({
    required InvitableUsersFamily super.from,
    required (int, String) super.argument,
  }) : super(
         retry: null,
         name: r'invitableUsersProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$invitableUsersHash();

  @override
  String toString() {
    return r'invitableUsersProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<List<InvitableUserDto>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<InvitableUserDto>> create(Ref ref) {
    final argument = this.argument as (int, String);
    return invitableUsers(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is InvitableUsersProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$invitableUsersHash() => r'ac59100c69b723f09bb5aabd0af35cd397c588d4';

/// Organizer's invite picker: users matching [query] who are not on the trip
/// yet. Fewer than 2 characters returns nothing without calling the API.

final class InvitableUsersFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<List<InvitableUserDto>>,
          (int, String)
        > {
  InvitableUsersFamily._()
    : super(
        retry: null,
        name: r'invitableUsersProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Organizer's invite picker: users matching [query] who are not on the trip
  /// yet. Fewer than 2 characters returns nothing without calling the API.

  InvitableUsersProvider call(int tripId, String query) =>
      InvitableUsersProvider._(argument: (tripId, query), from: this);

  @override
  String toString() => r'invitableUsersProvider';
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
    r'74778f631c0f6464b10128be7ccd49e2b3ca6b0c';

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
    r'cdc84a00646477198f171987af2dde6d201f0183';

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
