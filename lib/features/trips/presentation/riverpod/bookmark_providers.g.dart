// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bookmark_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Trips the signed-in user saved, newest first, from the bookmarks API
/// (`GET /trips/bookmarks`). Stored per user on the server, so they follow
/// the account across devices; rebuilt whenever the signed-in user changes.

@ProviderFor(BookmarkedTrips)
final bookmarkedTripsProvider = BookmarkedTripsProvider._();

/// Trips the signed-in user saved, newest first, from the bookmarks API
/// (`GET /trips/bookmarks`). Stored per user on the server, so they follow
/// the account across devices; rebuilt whenever the signed-in user changes.
final class BookmarkedTripsProvider
    extends $AsyncNotifierProvider<BookmarkedTrips, List<TripDto>> {
  /// Trips the signed-in user saved, newest first, from the bookmarks API
  /// (`GET /trips/bookmarks`). Stored per user on the server, so they follow
  /// the account across devices; rebuilt whenever the signed-in user changes.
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
}

String _$bookmarkedTripsHash() => r'9b3bab17a016fddf3451f1a2df1b827a345b9fda';

/// Trips the signed-in user saved, newest first, from the bookmarks API
/// (`GET /trips/bookmarks`). Stored per user on the server, so they follow
/// the account across devices; rebuilt whenever the signed-in user changes.

abstract class _$BookmarkedTrips extends $AsyncNotifier<List<TripDto>> {
  FutureOr<List<TripDto>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<TripDto>>, List<TripDto>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<TripDto>>, List<TripDto>>,
              AsyncValue<List<TripDto>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
