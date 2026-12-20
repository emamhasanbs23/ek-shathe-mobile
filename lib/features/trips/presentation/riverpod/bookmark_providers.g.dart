// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bookmark_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Trips the signed-in user bookmarked, newest first.
///
/// Device-only for now: kept per user in local storage as trip snapshots, so
/// the Saved list renders without a network call. There is no server sync.

@ProviderFor(BookmarkedTrips)
final bookmarkedTripsProvider = BookmarkedTripsProvider._();

/// Trips the signed-in user bookmarked, newest first.
///
/// Device-only for now: kept per user in local storage as trip snapshots, so
/// the Saved list renders without a network call. There is no server sync.
final class BookmarkedTripsProvider
    extends $NotifierProvider<BookmarkedTrips, List<TripDto>> {
  /// Trips the signed-in user bookmarked, newest first.
  ///
  /// Device-only for now: kept per user in local storage as trip snapshots, so
  /// the Saved list renders without a network call. There is no server sync.
  BookmarkedTripsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'bookmarkedTripsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$bookmarkedTripsHash();

  @$internal
  @override
  BookmarkedTrips create() => BookmarkedTrips();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<TripDto> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<TripDto>>(value),
    );
  }
}

String _$bookmarkedTripsHash() => r'f15ad3cca12b137b40956d5f2126103b1f8e7fc6';

/// Trips the signed-in user bookmarked, newest first.
///
/// Device-only for now: kept per user in local storage as trip snapshots, so
/// the Saved list renders without a network call. There is no server sync.

abstract class _$BookmarkedTrips extends $Notifier<List<TripDto>> {
  List<TripDto> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<TripDto>, List<TripDto>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<TripDto>, List<TripDto>>,
              List<TripDto>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
