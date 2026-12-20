import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/network/api/trip_api.dart';
import 'package:ek_shathe_mobile/core/network/dio_client.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/riverpod/auth_providers.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/join_request_dto.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/trip_dto.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/trip_member_dto.dart';
import 'package:ek_shathe_mobile/features/trips/data/repositories/trip_repository_impl.dart';
import 'package:ek_shathe_mobile/features/trips/domain/entities/trip_filter.dart';
import 'package:ek_shathe_mobile/features/trips/domain/repositories/trip_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'trip_providers.g.dart';

enum TripViewerRole { organizer, member, nonMember }

class TripDetailView {
  const TripDetailView({
    required this.trip,
    required this.members,
    required this.pendingRequests,
    required this.role,
    this.myJoinRequest,
  });

  final TripDto trip;
  final List<TripMemberDto> members;
  final List<JoinRequestDto> pendingRequests;
  final TripViewerRole role;

  /// The viewer's latest join request (only loaded for non-members).
  final JoinRequestDto? myJoinRequest;
}

@Riverpod(keepAlive: true)
TripApi tripApi(Ref ref) => TripApi(ref.watch(dioProvider));

@Riverpod(keepAlive: true)
TripRepository tripRepository(Ref ref) {
  return TripRepositoryImpl(api: ref.watch(tripApiProvider));
}

/// Current Discover search criteria. [discoverTripsProvider] reacts to it.
@riverpod
class DiscoverFilter extends _$DiscoverFilter {
  @override
  TripFilter build() => TripFilter.empty;

  void setQuery(String query) => state = state.copyWith(query: query);

  void setRange(({DateTime start, DateTime end})? range) =>
      state = state.withRange(range);

  void clear() => state = TripFilter.empty;
}

/// Current My Trips keyword. [myTripsProvider] reacts to it.
@riverpod
class MyTripsQuery extends _$MyTripsQuery {
  @override
  String build() => '';

  void set(String query) => state = query;
}

@riverpod
Future<List<TripDto>> discoverTrips(Ref ref) async {
  final filter = ref.watch(discoverFilterProvider);
  final result = await ref
      .watch(tripRepositoryProvider)
      .discover(filter: filter);
  return switch (result) {
    Left(:final value) => throw value,
    Right(:final value) => value,
  };
}

@riverpod
Future<List<TripDto>> myTrips(Ref ref) async {
  final query = ref.watch(myTripsQueryProvider);
  final result = await ref.watch(tripRepositoryProvider).listMine(query: query);
  return switch (result) {
    Left(:final value) => throw value,
    Right(:final value) => value,
  };
}

@riverpod
Future<TripDetailView> tripDetail(Ref ref, int tripId) async {
  final repo = ref.watch(tripRepositoryProvider);
  final user = await ref.watch(currentUserProvider.future);
  final userId = int.tryParse(user?.id ?? '');

  final tripResult = await repo.getTrip(tripId);
  final trip = switch (tripResult) {
    Left(:final value) => throw value,
    Right(:final value) => value,
  };

  final membersResult = await repo.listMembers(tripId);
  final members = switch (membersResult) {
    Left(:final value) => throw value,
    Right(:final value) => value,
  };

  final isOrganizer = userId != null && userId == trip.organizerId;
  final isMember =
      userId != null &&
      members.any((m) => m.userId == userId && m.status == 'ACTIVE');

  final role = isOrganizer
      ? TripViewerRole.organizer
      : isMember
      ? TripViewerRole.member
      : TripViewerRole.nonMember;

  var pending = <JoinRequestDto>[];
  if (isOrganizer && trip.status == 'OPEN') {
    final pendingResult = await repo.listJoinRequests(
      tripId: tripId,
      status: 'PENDING',
    );
    pending = switch (pendingResult) {
      Left(:final value) => throw value,
      Right(:final value) => value,
    };
  }

  JoinRequestDto? myJoinRequest;
  if (role == TripViewerRole.nonMember) {
    final myResult = await repo.getMyJoinRequest(tripId);
    // Non-fatal: if this fails, fall back to showing the join form.
    myJoinRequest = switch (myResult) {
      Left() => null,
      Right(:final value) => value,
    };
  }

  return TripDetailView(
    trip: trip,
    members: members,
    pendingRequests: pending,
    role: role,
    myJoinRequest: myJoinRequest,
  );
}

@riverpod
class CreateTripController extends _$CreateTripController {
  @override
  AsyncValue<TripDto?> build() => const AsyncData(null);

  Future<TripDto?> submit({
    required String destination,
    required String startDate,
    required String endDate,
    required int capacity,
    String? title,
    String? description,
    String? origin,
  }) async {
    state = const AsyncLoading();
    final result = await ref
        .read(tripRepositoryProvider)
        .createTrip(
          destination: destination,
          startDate: startDate,
          endDate: endDate,
          capacity: capacity,
          title: title,
          description: description,
          origin: origin,
        );
    switch (result) {
      case Left(:final value):
        state = AsyncError(value, StackTrace.current);
        return null;
      case Right(:final value):
        ref.invalidate(myTripsProvider);
        ref.invalidate(discoverTripsProvider);
        state = AsyncData(value);
        return value;
    }
  }
}

@riverpod
class TripActionController extends _$TripActionController {
  @override
  AsyncValue<String?> build() => const AsyncData(null);

  void _invalidateDetail(int tripId) {
    ref.invalidate(tripDetailProvider(tripId));
    ref.invalidate(myTripsProvider);
    ref.invalidate(discoverTripsProvider);
  }

  Future<bool> join({required int tripId, String? message}) async {
    state = const AsyncLoading();
    final result = await ref
        .read(tripRepositoryProvider)
        .createJoinRequest(tripId: tripId, message: message);
    return switch (result) {
      Left(:final value) => _fail(value),
      Right() => _ok(tripId, 'joined'),
    };
  }

  Future<bool> accept({required int tripId, required int requestId}) async {
    state = const AsyncLoading();
    final result = await ref
        .read(tripRepositoryProvider)
        .acceptJoinRequest(tripId: tripId, requestId: requestId);
    return switch (result) {
      Left(:final value) => _fail(value),
      Right() => _ok(tripId, 'accepted'),
    };
  }

  Future<bool> reject({required int tripId, required int requestId}) async {
    state = const AsyncLoading();
    final result = await ref
        .read(tripRepositoryProvider)
        .rejectJoinRequest(tripId: tripId, requestId: requestId);
    return switch (result) {
      Left(:final value) => _fail(value),
      Right() => _ok(tripId, 'rejected'),
    };
  }

  Future<bool> updateStatus({
    required int tripId,
    required String status,
  }) async {
    state = const AsyncLoading();
    final result = await ref
        .read(tripRepositoryProvider)
        .updateStatus(tripId: tripId, status: status);
    return switch (result) {
      Left(:final value) => _fail(value),
      Right() => _ok(tripId, 'status'),
    };
  }

  Future<bool> completeTrip({required int tripId}) async {
    state = const AsyncLoading();
    final result = await ref.read(tripRepositoryProvider).completeTrip(tripId);
    return switch (result) {
      Left(:final value) => _fail(value),
      Right() => _ok(tripId, 'completed'),
    };
  }

  bool _fail(Failure failure) {
    state = AsyncError(failure, StackTrace.current);
    return false;
  }

  bool _ok(int tripId, String marker) {
    _invalidateDetail(tripId);
    state = AsyncData(marker);
    return true;
  }
}
