import 'dart:convert';

import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/logger/app_logger.dart';
import 'package:ek_shathe_mobile/core/storage/secure_storage_service.dart';
import 'package:ek_shathe_mobile/core/storage/storage_keys.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/riverpod/auth_providers.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/trip_dto.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/riverpod/trip_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'bookmark_providers.g.dart';

/// Trips the signed-in user saved, newest first, from the bookmarks API
/// (`GET /trips/bookmarks`). Stored per user on the server, so they follow
/// the account across devices; rebuilt whenever the signed-in user changes.
@Riverpod(keepAlive: true)
class BookmarkedTrips extends _$BookmarkedTrips {
  @override
  Future<List<TripDto>> build() async {
    final userId = ref.watch(currentUserProvider).value?.id;
    if (userId == null) return const [];

    await _uploadDeviceBookmarks(userId);

    final result = await ref.read(tripRepositoryProvider).listBookmarks();
    return result.fold<List<TripDto>>(
      (failure) => throw failure,
      (trips) => trips,
    );
  }

  bool isBookmarked(int tripId) =>
      state.value?.any((t) => t.id == tripId) ?? false;

  /// Saves or removes [trip]. The list updates at once and is rolled back if
  /// the API call fails; the failure is returned so the UI can say so.
  Future<Failure?> toggle(TripDto trip) async {
    final save = !isBookmarked(trip.id);
    _apply(trip, saved: save);

    final result = await ref
        .read(tripRepositoryProvider)
        .setBookmarked(tripId: trip.id, bookmarked: save);
    if (!ref.mounted) return null;

    return result.fold<Failure?>((failure) {
      _apply(trip, saved: !save);
      return failure;
    }, (_) => null);
  }

  /// Adds or removes just [trip], leaving any other pending change alone.
  void _apply(TripDto trip, {required bool saved}) {
    final current = state.value ?? const <TripDto>[];
    final without = [
      for (final t in current)
        if (t.id != trip.id) t,
    ];
    state = AsyncData(saved ? [trip, ...without] : without);
  }

  /// Swaps in newer copies of saved trips (e.g. after a list reload) so
  /// seats and status shown on Saved don't lag behind other screens.
  void syncSnapshots(Iterable<TripDto> fresh) {
    final current = state.value;
    if (current == null || current.isEmpty) return;
    final byId = {for (final t in fresh) t.id: t};
    final next = [for (final t in current) byId[t.id] ?? t];
    var changed = false;
    for (var i = 0; i < next.length; i++) {
      if (next[i] != current[i]) changed = true;
    }
    if (changed) state = AsyncData(next);
  }

  /// One-time move of bookmarks saved on this device by older app versions
  /// to the server. The local copy is dropped once uploaded; on a network
  /// error it is kept and retried on the next load.
  Future<void> _uploadDeviceBookmarks(String userId) async {
    final storage = ref.read(secureStorageServiceProvider);
    final key = '${StorageKeys.bookmarkedTripsPrefix}$userId';
    final raw = await storage.read(key);
    if (raw == null) return;

    List<int> tripIds;
    try {
      tripIds = [
        for (final e in jsonDecode(raw) as List<dynamic>)
          TripDto.fromJson(e as Map<String, dynamic>).id,
      ];
    } on Object {
      await storage.delete(key);
      return;
    }

    final repository = ref.read(tripRepositoryProvider);
    // Oldest first so the newest local bookmark ends up newest on the server.
    for (final tripId in tripIds.reversed) {
      final result = await repository.setBookmarked(
        tripId: tripId,
        bookmarked: true,
      );
      final offline = result.match(
        (failure) => switch (failure) {
          NoConnectionFailure() ||
          TimeoutFailure() ||
          NetworkFailure() ||
          ServerFailure() => true,
          // e.g. the trip was deleted: nothing to retry.
          _ => false,
        },
        (_) => false,
      );
      if (offline) {
        AppLogger.w('Bookmark upload paused (offline); will retry later.');
        return;
      }
    }
    await storage.delete(key);
  }
}
