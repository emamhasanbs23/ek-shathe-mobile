import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/invitation_responses.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/join_request_dto.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/trip_dto.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/trip_invitation_dto.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/trip_member_dto.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/trip_responses.dart';
import 'package:ek_shathe_mobile/features/trips/domain/entities/trip_filter.dart';
import 'package:fpdart/fpdart.dart';

abstract class TripRepository {
  Future<Either<Failure, TripDto>> createTrip({
    required String destination,
    required String startDate,
    required String endDate,
    required int capacity,
    String? title,
    String? description,
    String? origin,
  });

  /// Trips the user is an active member of, optionally narrowed by [query].
  Future<Either<Failure, List<TripDto>>> listMine({String? query});

  /// Open trips with free seats, optionally narrowed by [filter].
  Future<Either<Failure, List<TripDto>>> discover({
    TripFilter filter = TripFilter.empty,
  });

  Future<Either<Failure, TripDto>> getTrip(int tripId);

  /// The user's saved trips, newest bookmark first (server-side, per user).
  Future<Either<Failure, List<TripDto>>> listBookmarks();

  /// Saves ([bookmarked] true) or removes a bookmark. Idempotent.
  Future<Either<Failure, void>> setBookmarked({
    required int tripId,
    required bool bookmarked,
  });

  Future<Either<Failure, JoinRequestDto>> createJoinRequest({
    required int tripId,
    String? message,
  });

  Future<Either<Failure, List<JoinRequestDto>>> listJoinRequests({
    required int tripId,
    String? status,
  });

  /// The current user's latest join request for [tripId], or null if none.
  Future<Either<Failure, JoinRequestDto?>> getMyJoinRequest(int tripId);

  Future<Either<Failure, AcceptJoinData>> acceptJoinRequest({
    required int tripId,
    required int requestId,
  });

  Future<Either<Failure, JoinRequestDto>> rejectJoinRequest({
    required int tripId,
    required int requestId,
  });

  /// Organizer-only: users matching [query] (name or email, min 2 chars).
  Future<Either<Failure, List<InvitableUserDto>>> searchInvitableUsers({
    required int tripId,
    required String query,
  });

  Future<Either<Failure, TripInvitationDto>> createInvitation({
    required int tripId,
    required int userId,
  });

  Future<Either<Failure, List<TripInvitationDto>>> listInvitations({
    required int tripId,
    String? status,
  });

  /// The current user's pending invitation to [tripId], or null if none.
  Future<Either<Failure, TripInvitationDto?>> getMyInvitation(int tripId);

  Future<Either<Failure, TripInvitationDto>> cancelInvitation({
    required int tripId,
    required int invitationId,
  });

  Future<Either<Failure, AcceptInvitationData>> acceptInvitation({
    required int tripId,
    required int invitationId,
  });

  Future<Either<Failure, TripInvitationDto>> declineInvitation({
    required int tripId,
    required int invitationId,
  });

  Future<Either<Failure, List<TripMemberDto>>> listMembers(int tripId);

  Future<Either<Failure, TripDto>> updateStatus({
    required int tripId,
    required String status,
  });

  Future<Either<Failure, TripDto>> completeTrip(int tripId);
}
