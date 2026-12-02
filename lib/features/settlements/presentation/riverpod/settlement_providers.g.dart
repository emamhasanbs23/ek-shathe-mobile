// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settlement_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(settlementApi)
final settlementApiProvider = SettlementApiProvider._();

final class SettlementApiProvider
    extends $FunctionalProvider<SettlementApi, SettlementApi, SettlementApi>
    with $Provider<SettlementApi> {
  SettlementApiProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'settlementApiProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$settlementApiHash();

  @$internal
  @override
  $ProviderElement<SettlementApi> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SettlementApi create(Ref ref) {
    return settlementApi(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SettlementApi value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SettlementApi>(value),
    );
  }
}

String _$settlementApiHash() => r'3bdfd840ff754e3a73b7d960971685a5156f4317';

@ProviderFor(settlementRepository)
final settlementRepositoryProvider = SettlementRepositoryProvider._();

final class SettlementRepositoryProvider
    extends
        $FunctionalProvider<
          SettlementRepository,
          SettlementRepository,
          SettlementRepository
        >
    with $Provider<SettlementRepository> {
  SettlementRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'settlementRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$settlementRepositoryHash();

  @$internal
  @override
  $ProviderElement<SettlementRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SettlementRepository create(Ref ref) {
    return settlementRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SettlementRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SettlementRepository>(value),
    );
  }
}

String _$settlementRepositoryHash() =>
    r'451257febb1e52aa40e1d52a33878c1154d1ed30';

@ProviderFor(tripSettlement)
final tripSettlementProvider = TripSettlementFamily._();

final class TripSettlementProvider
    extends
        $FunctionalProvider<
          AsyncValue<SettlementSnapshotDto?>,
          SettlementSnapshotDto?,
          FutureOr<SettlementSnapshotDto?>
        >
    with
        $FutureModifier<SettlementSnapshotDto?>,
        $FutureProvider<SettlementSnapshotDto?> {
  TripSettlementProvider._({
    required TripSettlementFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'tripSettlementProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$tripSettlementHash();

  @override
  String toString() {
    return r'tripSettlementProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<SettlementSnapshotDto?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<SettlementSnapshotDto?> create(Ref ref) {
    final argument = this.argument as int;
    return tripSettlement(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is TripSettlementProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$tripSettlementHash() => r'a822d48382a434634f2e727f43cd876f92a7623c';

final class TripSettlementFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<SettlementSnapshotDto?>, int> {
  TripSettlementFamily._()
    : super(
        retry: null,
        name: r'tripSettlementProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  TripSettlementProvider call(int tripId) =>
      TripSettlementProvider._(argument: tripId, from: this);

  @override
  String toString() => r'tripSettlementProvider';
}

@ProviderFor(SettlementActionController)
final settlementActionControllerProvider =
    SettlementActionControllerProvider._();

final class SettlementActionControllerProvider
    extends $NotifierProvider<SettlementActionController, AsyncValue<String?>> {
  SettlementActionControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'settlementActionControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$settlementActionControllerHash();

  @$internal
  @override
  SettlementActionController create() => SettlementActionController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<String?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<String?>>(value),
    );
  }
}

String _$settlementActionControllerHash() =>
    r'd233d36adae48a45eaf44386cc6f9de1accf5482';

abstract class _$SettlementActionController
    extends $Notifier<AsyncValue<String?>> {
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
