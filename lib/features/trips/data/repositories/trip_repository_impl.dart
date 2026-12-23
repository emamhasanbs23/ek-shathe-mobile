import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/logger/app_logger.dart';
import 'package:ek_shathe_mobile/core/network/api/trip_api.dart';
import 'package:ek_shathe_mobile/core/network/network_guard.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/create_trip_request.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/invitation_responses.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/join_request_body.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/join_request_dto.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/trip_dto.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/trip_invitation_dto.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/trip_member_dto.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/trip_responses.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/update_trip_status_request.dart';
import 'package:ek_shathe_mobile/features/trips/domain/entities/trip_filter.dart';
import 'package:ek_shathe_mobile/features/trips/domain/repositories/trip_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:intl/intl.dart';

class TripRepositoryImpl implements TripRepository {
  TripRepositoryImpl({required TripApi api}) : _api = api;

  final TripApi _api;

  Future<Either<Failure, T>> _run<T>(
    String tag,
    Future<T> Function() action,
  ) async {
    try {
      return Right(await action());
    } on Failure catch (failure) {
      AppLogger.w('$tag rejected: ${failure.message}');
      return Left(failure);
    } on Object catch (error, stackTrace) {
      AppLogger.e(tag, error: error, stackTrace: stackTrace);
      return const Left(UnexpectedFailure());
    }
  }

  @override
  Future<Either<Failure, TripDto>> createTrip({
    required String destination,
    required String startDate,
    required String endDate,
    required int capacity,
    String? title,
    String? description,
    String? origin,
  }) {
    return _run('TripRepository.createTrip', () async {
      final response = await guardApi(
        'TripRepository.createTrip',
        () => _api.createTrip(
          CreateTripRequest(
            destination: destination,
            startDate: startDate,
            endDate: endDate,
            capacity: capacity,
            title: title,
            description: description,
            origin: origin,
          ),
        ),
      );
      final data = response.data;
      if (data == null) throw const UnexpectedFailure();
      return data;
    });
  }

  @override
  Future<Either<Failure, List<TripDto>>> listMine({String? query}) {
    return _run('TripRepository.listMine', () async {
      final q = query?.trim();
      final response = await guardApi(
        'TripRepository.listMine',
        () => _api.listMine(q: (q == null || q.isEmpty) ? null : q),
      );
      return response.data;
    });
  }

  @override
  Future<Either<Failure, List<TripDto>>> listBookmarks() {
    const tag = 'TripRepository.listBookmarks';
    return _run(tag, () async {
      final response = await guardApi(tag, _api.listBookmarks);
      return response.data;
    });
  }

  @override
  Future<Either<Failure, void>> setBookmarked({
    required int tripId,
    required bool bookmarked,
  }) {
    const tag = 'TripRepository.setBookmarked';
    return _run(tag, () async {
      await guardApi(
        tag,
        () =>
            bookmarked ? _api.addBookmark(tripId) : _api.removeBookmark(tripId),
      );
    });
  }

  @override
  Future<Either<Failure, List<TripDto>>> discover({
    TripFilter filter = TripFilter.empty,
  }) {
    return _run('TripRepository.discover', () async {
      final dateFormat = DateFormat('yyyy-MM-dd');
      final range = filter.range;
      final response = await guardApi(
        'TripRepository.discover',
        () => _api.discover(
          q: filter.hasQuery ? filter.trimmedQuery : null,
          from: range == null ? null : dateFormat.format(range.start),
          to: range == null ? null : dateFormat.format(range.end),
        ),
      );
      return response.data;
    });
  }

  @override
  Future<Either<Failure, TripDto>> getTrip(int tripId) {
    return _run('TripRepository.getTrip', () async {
      final response = await guardApi(
        'TripRepository.getTrip',
        () => _api.getTrip(tripId),
      );
      final data = response.data;
      if (data == null) throw const UnexpectedFailure();
      return data;
    });
  }

  @override
  Future<Either<Failure, JoinRequestDto>> createJoinRequest({
    required int tripId,
    String? message,
  }) {
    return _run('TripRepository.createJoinRequest', () async {
      final response = await guardApi(
        'TripRepository.createJoinRequest',
        () => _api.createJoinRequest(tripId, JoinRequestBody(message: message)),
      );
      final data = response.data;
      if (data == null) throw const UnexpectedFailure();
      return data;
    });
  }

  @override
  Future<Either<Failure, List<JoinRequestDto>>> listJoinRequests({
    required int tripId,
    String? status,
  }) {
    return _run('TripRepository.listJoinRequests', () async {
      final response = await guardApi(
        'TripRepository.listJoinRequests',
        () => _api.listJoinRequests(tripId, status: status),
      );
      return response.data;
    });
  }

  @override
  Future<Either<Failure, JoinRequestDto?>> getMyJoinRequest(int tripId) {
    return _run('TripRepository.getMyJoinRequest', () async {
      final response = await guardApi(
        'TripRepository.getMyJoinRequest',
        () => _api.getMyJoinRequest(tripId),
      );
      return response.data;
    });
  }

  @override
  Future<Either<Failure, AcceptJoinData>> acceptJoinRequest({
    required int tripId,
    required int requestId,
  }) {
    return _run('TripRepository.acceptJoinRequest', () async {
      final response = await guardApi(
        'TripRepository.acceptJoinRequest',
        () => _api.acceptJoinRequest(tripId, requestId),
      );
      final data = response.data;
      if (data == null) throw const UnexpectedFailure();
      return data;
    });
  }

  @override
  Future<Either<Failure, JoinRequestDto>> rejectJoinRequest({
    required int tripId,
    required int requestId,
  }) {
    return _run('TripRepository.rejectJoinRequest', () async {
      final response = await guardApi(
        'TripRepository.rejectJoinRequest',
        () => _api.rejectJoinRequest(tripId, requestId),
      );
      final data = response.data;
      if (data == null) throw const UnexpectedFailure();
      return data;
    });
  }

  @override
  Future<Either<Failure, List<InvitableUserDto>>> searchInvitableUsers({
    required int tripId,
    required String query,
  }) {
    const tag = 'TripRepository.searchInvitableUsers';
    return _run(tag, () async {
      final response = await guardApi(
        tag,
        () => _api.searchInvitableUsers(tripId, q: query.trim()),
      );
      return response.data;
    });
  }

  @override
  Future<Either<Failure, TripInvitationDto>> createInvitation({
    required int tripId,
    required int userId,
  }) {
    const tag = 'TripRepository.createInvitation';
    return _run(tag, () async {
      final response = await guardApi(
        tag,
        () => _api.createInvitation(
          tripId,
          CreateInvitationRequest(userId: userId),
        ),
      );
      final data = response.data;
      if (data == null) throw const UnexpectedFailure();
      return data;
    });
  }

  @override
  Future<Either<Failure, List<TripInvitationDto>>> listInvitations({
    required int tripId,
    String? status,
  }) {
    const tag = 'TripRepository.listInvitations';
    return _run(tag, () async {
      final response = await guardApi(
        tag,
        () => _api.listInvitations(tripId, status: status),
      );
      return response.data;
    });
  }

  @override
  Future<Either<Failure, TripInvitationDto?>> getMyInvitation(int tripId) {
    const tag = 'TripRepository.getMyInvitation';
    return _run(tag, () async {
      final response = await guardApi(tag, () => _api.getMyInvitation(tripId));
      return response.data;
    });
  }

  @override
  Future<Either<Failure, TripInvitationDto>> cancelInvitation({
    required int tripId,
    required int invitationId,
  }) {
    const tag = 'TripRepository.cancelInvitation';
    return _run(tag, () async {
      final response = await guardApi(
        tag,
        () => _api.cancelInvitation(tripId, invitationId),
      );
      final data = response.data;
      if (data == null) throw const UnexpectedFailure();
      return data;
    });
  }

  @override
  Future<Either<Failure, AcceptInvitationData>> acceptInvitation({
    required int tripId,
    required int invitationId,
  }) {
    const tag = 'TripRepository.acceptInvitation';
    return _run(tag, () async {
      final response = await guardApi(
        tag,
        () => _api.acceptInvitation(tripId, invitationId),
      );
      final data = response.data;
      if (data == null) throw const UnexpectedFailure();
      return data;
    });
  }

  @override
  Future<Either<Failure, TripInvitationDto>> declineInvitation({
    required int tripId,
    required int invitationId,
  }) {
    const tag = 'TripRepository.declineInvitation';
    return _run(tag, () async {
      final response = await guardApi(
        tag,
        () => _api.declineInvitation(tripId, invitationId),
      );
      final data = response.data;
      if (data == null) throw const UnexpectedFailure();
      return data;
    });
  }

  @override
  Future<Either<Failure, List<TripMemberDto>>> listMembers(int tripId) {
    return _run('TripRepository.listMembers', () async {
      final response = await guardApi(
        'TripRepository.listMembers',
        () => _api.listMembers(tripId),
      );
      return response.data;
    });
  }

  @override
  Future<Either<Failure, TripDto>> updateStatus({
    required int tripId,
    required String status,
  }) {
    return _run('TripRepository.updateStatus', () async {
      final response = await guardApi(
        'TripRepository.updateStatus',
        () =>
            _api.updateStatus(tripId, UpdateTripStatusRequest(status: status)),
      );
      final data = response.data;
      if (data == null) throw const UnexpectedFailure();
      return data;
    });
  }

  @override
  Future<Either<Failure, TripDto>> completeTrip(int tripId) {
    return _run('TripRepository.completeTrip', () async {
      final response = await guardApi(
        'TripRepository.completeTrip',
        () => _api.completeTrip(tripId),
      );
      final data = response.data;
      if (data == null) throw const UnexpectedFailure();
      return data;
    });
  }
}
