import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/network/api/trip_api.dart';
import 'package:ek_shathe_mobile/core/network/dio_client.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/riverpod/auth_providers.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/join_request_dto.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/trip_dto.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/trip_invitation_dto.dart';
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
    this.pendingInvitations = const [],
    this.myInvitation,
  });

  final TripDto trip;
  final List<TripMemberDto> members;
  final List<JoinRequestDto> pendingRequests;
  final TripViewerRole role;

  /// The viewer's latest join request (only loaded for non-members).
  final JoinRequestDto? myJoinRequest;

  /// Invitations the organizer sent that are still waiting (organizer only).
  final List<TripInvitationDto> pendingInvitations;

  /// The viewer's pending invitation to this trip (non-members only).
  final TripInvitationDto? myInvitation;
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

/// Every trip the user is a member of, unfiltered (the search on the
/// My trips screen does not narrow it). The Home tab picks its open trips
/// from this.
@riverpod
Future<List<TripDto>> homeTrips(Ref ref) async {
  final result = await ref.watch(tripRepositoryProvider).listMine();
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

  var pendingInvitations = <TripInvitationDto>[];
  if (isOrganizer && trip.status == 'OPEN') {
    final result = await repo.listInvitations(
      tripId: tripId,
      status: 'PENDING',
    );
    // Non-fatal: the invite list is secondary to the rest of the screen.
    final memberIds = {
      for (final m in members)
        if (m.status == 'ACTIVE') m.userId,
    };
    pendingInvitations = switch (result) {
      Left() => const [],
      // Someone who got in another way (e.g. a join request) is not
      // "waiting" any more, even if an old invitation row says so.
      Right(:final value) =>
        value.where((i) => !memberIds.contains(i.invitedUserId)).toList(),
    };
  }

  TripInvitationDto? myInvitation;
  if (role == TripViewerRole.nonMember) {
    final result = await repo.getMyInvitation(tripId);
    myInvitation = switch (result) {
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
    pendingInvitations: pendingInvitations,
    myInvitation: myInvitation,
  );
}

/// Organizer's invite picker: users matching [query] who are not on the trip
/// yet. Fewer than 2 characters returns nothing without calling the API.
@riverpod
Future<List<InvitableUserDto>> invitableUsers(
  Ref ref,
  int tripId,
  String query,
) async {
  final trimmed = query.trim();
  if (trimmed.length < 2) return const [];
  final result = await ref
      .watch(tripRepositoryProvider)
      .searchInvitableUsers(tripId: tripId, query: trimmed);
  return switch (result) {
    Left(:final value) => throw value,
    Right(:final value) => value,
  };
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
        ref.invalidate(homeTripsProvider);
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
    ref.invalidate(homeTripsProvider);
    ref
      ..invalidate(discoverTripsProvider)
      ..invalidate(invitableUsersProvider);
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

  /// Organizer invites [userId] to the trip.
  Future<bool> invite({required int tripId, required int userId}) async {
    state = const AsyncLoading();
    final result = await ref
        .read(tripRepositoryProvider)
        .createInvitation(tripId: tripId, userId: userId);
    return switch (result) {
      Left(:final value) => _fail(value),
      Right() => _ok(tripId, 'invited'),
    };
  }

  /// Organizer withdraws a pending invitation.
  Future<bool> cancelInvitation({
    required int tripId,
    required int invitationId,
  }) async {
    state = const AsyncLoading();
    final result = await ref
        .read(tripRepositoryProvider)
        .cancelInvitation(tripId: tripId, invitationId: invitationId);
    return switch (result) {
      Left(:final value) => _fail(value),
      Right() => _ok(tripId, 'invitation-cancelled'),
    };
  }

  /// Invitee accepts and becomes a member.
  Future<bool> acceptInvitation({
    required int tripId,
    required int invitationId,
  }) async {
    state = const AsyncLoading();
    final result = await ref
        .read(tripRepositoryProvider)
        .acceptInvitation(tripId: tripId, invitationId: invitationId);
    return switch (result) {
      Left(:final value) => _fail(value),
      Right() => _ok(tripId, 'invitation-accepted'),
    };
  }

  Future<bool> declineInvitation({
    required int tripId,
    required int invitationId,
  }) async {
    state = const AsyncLoading();
    final result = await ref
        .read(tripRepositoryProvider)
        .declineInvitation(tripId: tripId, invitationId: invitationId);
    return switch (result) {
      Left(:final value) => _fail(value),
      Right() => _ok(tripId, 'invitation-declined'),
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
