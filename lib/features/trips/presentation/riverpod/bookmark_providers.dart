import 'dart:async';
import 'dart:convert';

import 'package:ek_shathe_mobile/core/storage/secure_storage_service.dart';
import 'package:ek_shathe_mobile/core/storage/storage_keys.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/riverpod/auth_providers.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/trip_dto.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'bookmark_providers.g.dart';

/// Trips the signed-in user bookmarked, newest first.
///
/// Device-only for now: kept per user in local storage as trip snapshots, so
/// the Saved list renders without a network call. There is no server sync.
@Riverpod(keepAlive: true)
class BookmarkedTrips extends _$BookmarkedTrips {
  String? _storageKey;

  /// Set once the user changes the list, so a slow initial read cannot
  /// overwrite it.
  bool _touched = false;

  @override
  List<TripDto> build() {
    final userId = ref.watch(currentUserProvider).value?.id;
    _touched = false;
    _storageKey = userId == null
        ? null
        : '${StorageKeys.bookmarkedTripsPrefix}$userId';
    final key = _storageKey;
    if (key != null) unawaited(_load(key));
    return const [];
  }

  bool isBookmarked(int tripId) => state.any((t) => t.id == tripId);

  void toggle(TripDto trip) {
    _touched = true;
    state = isBookmarked(trip.id)
        ? [
            for (final t in state)
              if (t.id != trip.id) t,
          ]
        : [trip, ...state];
    unawaited(_save());
  }

  /// Refreshes stored snapshots with newer copies of the same trips (e.g.
  /// after a list reload) so seats and status do not go stale.
  void syncSnapshots(Iterable<TripDto> fresh) {
    if (state.isEmpty) return;
    final byId = {for (final t in fresh) t.id: t};
    var changed = false;
    final next = [for (final t in state) byId[t.id] ?? t];
    for (var i = 0; i < next.length; i++) {
      if (next[i] != state[i]) changed = true;
    }
    if (!changed) return;
    state = next;
    unawaited(_save());
  }

  Future<void> _load(String key) async {
    final storage = ref.read(secureStorageServiceProvider);
    final raw = await storage.read(key);
    if (!ref.mounted || _touched || key != _storageKey || raw == null) return;
    try {
      final list = (jsonDecode(raw) as List<dynamic>)
          .map((e) => TripDto.fromJson(e as Map<String, dynamic>))
          .toList();
      state = list;
    } on Object {
      // Corrupt or outdated payload: start fresh rather than crash.
      await storage.delete(key);
    }
  }

  Future<void> _save() async {
    final key = _storageKey;
    if (key == null) return;
    final payload = jsonEncode([for (final t in state) t.toJson()]);
    await ref.read(secureStorageServiceProvider).write(key, payload);
  }
}
