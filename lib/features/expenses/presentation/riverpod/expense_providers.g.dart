// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expense_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(expenseApi)
final expenseApiProvider = ExpenseApiProvider._();

final class ExpenseApiProvider
    extends $FunctionalProvider<ExpenseApi, ExpenseApi, ExpenseApi>
    with $Provider<ExpenseApi> {
  ExpenseApiProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'expenseApiProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$expenseApiHash();

  @$internal
  @override
  $ProviderElement<ExpenseApi> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ExpenseApi create(Ref ref) {
    return expenseApi(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ExpenseApi value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ExpenseApi>(value),
    );
  }
}

String _$expenseApiHash() => r'3b7173cd140a772c413954bd034313ad34435163';

@ProviderFor(expenseRepository)
final expenseRepositoryProvider = ExpenseRepositoryProvider._();

final class ExpenseRepositoryProvider
    extends
        $FunctionalProvider<
          ExpenseRepository,
          ExpenseRepository,
          ExpenseRepository
        >
    with $Provider<ExpenseRepository> {
  ExpenseRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'expenseRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$expenseRepositoryHash();

  @$internal
  @override
  $ProviderElement<ExpenseRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ExpenseRepository create(Ref ref) {
    return expenseRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ExpenseRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ExpenseRepository>(value),
    );
  }
}

String _$expenseRepositoryHash() => r'682e817ae252d95b5622631698993ca83ae9a909';

@ProviderFor(tripExpenses)
final tripExpensesProvider = TripExpensesFamily._();

final class TripExpensesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<ExpenseDto>>,
          List<ExpenseDto>,
          FutureOr<List<ExpenseDto>>
        >
    with $FutureModifier<List<ExpenseDto>>, $FutureProvider<List<ExpenseDto>> {
  TripExpensesProvider._({
    required TripExpensesFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'tripExpensesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$tripExpensesHash();

  @override
  String toString() {
    return r'tripExpensesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<ExpenseDto>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<ExpenseDto>> create(Ref ref) {
    final argument = this.argument as int;
    return tripExpenses(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is TripExpensesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$tripExpensesHash() => r'ae1b08ba443c5788b6a2b6a2e843470ee52676a3';

final class TripExpensesFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<ExpenseDto>>, int> {
  TripExpensesFamily._()
    : super(
        retry: null,
        name: r'tripExpensesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  TripExpensesProvider call(int tripId) =>
      TripExpensesProvider._(argument: tripId, from: this);

  @override
  String toString() => r'tripExpensesProvider';
}

@ProviderFor(expenseDetail)
final expenseDetailProvider = ExpenseDetailFamily._();

final class ExpenseDetailProvider
    extends
        $FunctionalProvider<
          AsyncValue<ExpenseDto>,
          ExpenseDto,
          FutureOr<ExpenseDto>
        >
    with $FutureModifier<ExpenseDto>, $FutureProvider<ExpenseDto> {
  ExpenseDetailProvider._({
    required ExpenseDetailFamily super.from,
    required (int, int) super.argument,
  }) : super(
         retry: null,
         name: r'expenseDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$expenseDetailHash();

  @override
  String toString() {
    return r'expenseDetailProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<ExpenseDto> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<ExpenseDto> create(Ref ref) {
    final argument = this.argument as (int, int);
    return expenseDetail(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is ExpenseDetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$expenseDetailHash() => r'c93d327ad4ab01924136020cf1e6694451b7983f';

final class ExpenseDetailFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<ExpenseDto>, (int, int)> {
  ExpenseDetailFamily._()
    : super(
        retry: null,
        name: r'expenseDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ExpenseDetailProvider call(int tripId, int expenseId) =>
      ExpenseDetailProvider._(argument: (tripId, expenseId), from: this);

  @override
  String toString() => r'expenseDetailProvider';
}

@ProviderFor(expenseAdjustments)
final expenseAdjustmentsProvider = ExpenseAdjustmentsFamily._();

final class ExpenseAdjustmentsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<ExpenseAdjustmentDto>>,
          List<ExpenseAdjustmentDto>,
          FutureOr<List<ExpenseAdjustmentDto>>
        >
    with
        $FutureModifier<List<ExpenseAdjustmentDto>>,
        $FutureProvider<List<ExpenseAdjustmentDto>> {
  ExpenseAdjustmentsProvider._({
    required ExpenseAdjustmentsFamily super.from,
    required (int, int) super.argument,
  }) : super(
         retry: null,
         name: r'expenseAdjustmentsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$expenseAdjustmentsHash();

  @override
  String toString() {
    return r'expenseAdjustmentsProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<List<ExpenseAdjustmentDto>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<ExpenseAdjustmentDto>> create(Ref ref) {
    final argument = this.argument as (int, int);
    return expenseAdjustments(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is ExpenseAdjustmentsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$expenseAdjustmentsHash() =>
    r'ebd8e8ffa42a3cbe3af768fd3eff0366a3d5749e';

final class ExpenseAdjustmentsFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<List<ExpenseAdjustmentDto>>,
          (int, int)
        > {
  ExpenseAdjustmentsFamily._()
    : super(
        retry: null,
        name: r'expenseAdjustmentsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ExpenseAdjustmentsProvider call(int tripId, int expenseId) =>
      ExpenseAdjustmentsProvider._(argument: (tripId, expenseId), from: this);

  @override
  String toString() => r'expenseAdjustmentsProvider';
}

@ProviderFor(tripBalances)
final tripBalancesProvider = TripBalancesFamily._();

final class TripBalancesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<BalanceDto>>,
          List<BalanceDto>,
          FutureOr<List<BalanceDto>>
        >
    with $FutureModifier<List<BalanceDto>>, $FutureProvider<List<BalanceDto>> {
  TripBalancesProvider._({
    required TripBalancesFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'tripBalancesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$tripBalancesHash();

  @override
  String toString() {
    return r'tripBalancesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<BalanceDto>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<BalanceDto>> create(Ref ref) {
    final argument = this.argument as int;
    return tripBalances(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is TripBalancesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$tripBalancesHash() => r'86ebe7afcc9227d52097c5ba9fb1fbdf011c659d';

final class TripBalancesFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<BalanceDto>>, int> {
  TripBalancesFamily._()
    : super(
        retry: null,
        name: r'tripBalancesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  TripBalancesProvider call(int tripId) =>
      TripBalancesProvider._(argument: tripId, from: this);

  @override
  String toString() => r'tripBalancesProvider';
}

@ProviderFor(ExpenseActionController)
final expenseActionControllerProvider = ExpenseActionControllerProvider._();

final class ExpenseActionControllerProvider
    extends $NotifierProvider<ExpenseActionController, AsyncValue<String?>> {
  ExpenseActionControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'expenseActionControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$expenseActionControllerHash();

  @$internal
  @override
  ExpenseActionController create() => ExpenseActionController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<String?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<String?>>(value),
    );
  }
}

String _$expenseActionControllerHash() =>
    r'ee7dfd2750f9998f46a9894d4f4d98ec1c178229';

abstract class _$ExpenseActionController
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
