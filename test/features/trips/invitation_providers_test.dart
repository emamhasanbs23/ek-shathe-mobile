import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/features/auth/domain/entities/auth_user.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/riverpod/auth_providers.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/invitation_responses.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/join_request_dto.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/trip_dto.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/trip_invitation_dto.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/trip_member_dto.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/trip_responses.dart';
import 'package:ek_shathe_mobile/features/trips/domain/repositories/trip_repository.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/riverpod/trip_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements TripRepository {}

const _tripId = 7;

TripDto _trip({int organizerId = 1}) => TripDto(
  id: _tripId,
  destination: 'Sylhet',
  startDate: DateTime.utc(2027),
  endDate: DateTime.utc(2027, 1, 3),
  capacity: 4,
  organizerId: organizerId,
  status: 'OPEN',
  memberCount: 1,
  seatsLeft: 3,
);

TripMemberDto _member(int userId, String role) => TripMemberDto(
  id: userId,
  tripId: _tripId,
  userId: userId,
  role: role,
  status: 'ACTIVE',
);

TripInvitationDto _invitation({int id = 3, int userId = 5}) =>
    TripInvitationDto(
      id: id,
      tripId: _tripId,
      invitedUserId: userId,
      invitedBy: 1,
      status: 'PENDING',
    );

void main() {
  late _MockRepo repo;

  ProviderContainer makeContainer({required String userId}) {
    final container = ProviderContainer(
      overrides: [
        tripRepositoryProvider.overrideWithValue(repo),
        currentUserProvider.overrideWith(
          (ref) async => AuthUser(id: userId, email: 'a@x.com'),
        ),
      ],
    );
    addTearDown(container.dispose);
    return container;
  }

  setUp(() {
    repo = _MockRepo();
    when(
      () => repo.listMembers(any()),
    ).thenAnswer((_) async => Right([_member(1, 'ORGANIZER')]));
    when(
      () => repo.listJoinRequests(
        tripId: any(named: 'tripId'),
        status: any(named: 'status'),
      ),
    ).thenAnswer((_) async => const Right(<JoinRequestDto>[]));
    when(
      () => repo.getMyJoinRequest(any()),
    ).thenAnswer((_) async => const Right<Failure, JoinRequestDto?>(null));
  });

  group('tripDetail', () {
    test('organizer sees the pending invitations they sent', () async {
      when(() => repo.getTrip(_tripId)).thenAnswer((_) async => Right(_trip()));
      when(
        () => repo.listInvitations(
          tripId: _tripId,
          status: any(named: 'status'),
        ),
      ).thenAnswer((_) async => Right([_invitation()]));

      final container = makeContainer(userId: '1');
      final detail = await container.read(tripDetailProvider(_tripId).future);

      expect(detail.role, TripViewerRole.organizer);
      expect(detail.pendingInvitations.map((i) => i.id), [3]);
      expect(detail.myInvitation, isNull);
      verify(
        () => repo.listInvitations(tripId: _tripId, status: 'PENDING'),
      ).called(1);
      verifyNever(() => repo.getMyInvitation(any()));
    });

    test('an invited non-member gets their pending invitation', () async {
      when(() => repo.getTrip(_tripId)).thenAnswer((_) async => Right(_trip()));
      when(
        () => repo.getMyInvitation(_tripId),
      ).thenAnswer((_) async => Right(_invitation()));

      final container = makeContainer(userId: '5');
      final detail = await container.read(tripDetailProvider(_tripId).future);

      expect(detail.role, TripViewerRole.nonMember);
      expect(detail.myInvitation?.id, 3);
      expect(detail.pendingInvitations, isEmpty);
      verifyNever(
        () => repo.listInvitations(
          tripId: any(named: 'tripId'),
          status: any(named: 'status'),
        ),
      );
    });

    test('a failed invitation lookup does not break the screen', () async {
      when(() => repo.getTrip(_tripId)).thenAnswer((_) async => Right(_trip()));
      when(
        () => repo.getMyInvitation(_tripId),
      ).thenAnswer((_) async => const Left(UnexpectedFailure()));

      final container = makeContainer(userId: '5');
      final detail = await container.read(tripDetailProvider(_tripId).future);

      expect(detail.myInvitation, isNull);
    });
  });

  group('invitableUsers', () {
    test('does not call the API for fewer than 2 characters', () async {
      final container = makeContainer(userId: '1');

      final users = await container.read(
        invitableUsersProvider(_tripId, ' a ').future,
      );

      expect(users, isEmpty);
      verifyNever(
        () => repo.searchInvitableUsers(
          tripId: any(named: 'tripId'),
          query: any(named: 'query'),
        ),
      );
    });

    test('returns the matches for a real query', () async {
      when(
        () => repo.searchInvitableUsers(tripId: _tripId, query: 'zed'),
      ).thenAnswer(
        (_) async => const Right([InvitableUserDto(id: 9, name: 'Zed')]),
      );
      final container = makeContainer(userId: '1');

      final users = await container.read(
        invitableUsersProvider(_tripId, 'zed').future,
      );

      expect(users.single.name, 'Zed');
    });
  });

  group('TripActionController invitations', () {
    test('invite succeeds and reports it', () async {
      when(
        () => repo.createInvitation(tripId: _tripId, userId: 9),
      ).thenAnswer((_) async => Right(_invitation(userId: 9)));
      final container = makeContainer(userId: '1');

      final ok = await container
          .read(tripActionControllerProvider.notifier)
          .invite(tripId: _tripId, userId: 9);

      expect(ok, isTrue);
      expect(container.read(tripActionControllerProvider).value, 'invited');
    });

    test('accept returns false and keeps the failure when rejected', () async {
      when(
        () => repo.acceptInvitation(tripId: _tripId, invitationId: 3),
      ).thenAnswer((_) async => const Left(UnexpectedFailure()));
      final container = makeContainer(userId: '5');

      final ok = await container
          .read(tripActionControllerProvider.notifier)
          .acceptInvitation(tripId: _tripId, invitationId: 3);

      expect(ok, isFalse);
      expect(
        container.read(tripActionControllerProvider).error,
        isA<UnexpectedFailure>(),
      );
    });

    test('accept and decline succeed', () async {
      when(
        () => repo.acceptInvitation(tripId: _tripId, invitationId: 3),
      ).thenAnswer(
        (_) async => Right(
          AcceptInvitationData(
            invitation: _invitation().copyWith(status: 'ACCEPTED'),
            trip: const AcceptJoinTripSummary(
              id: _tripId,
              memberCount: 2,
              seatsLeft: 2,
              capacity: 4,
              status: 'OPEN',
            ),
          ),
        ),
      );
      when(
        () => repo.declineInvitation(tripId: _tripId, invitationId: 4),
      ).thenAnswer(
        (_) async => Right(_invitation(id: 4).copyWith(status: 'DECLINED')),
      );
      final container = makeContainer(userId: '5');
      final notifier = container.read(tripActionControllerProvider.notifier);

      expect(
        await notifier.acceptInvitation(tripId: _tripId, invitationId: 3),
        isTrue,
      );
      expect(
        container.read(tripActionControllerProvider).value,
        'invitation-accepted',
      );
      expect(
        await notifier.declineInvitation(tripId: _tripId, invitationId: 4),
        isTrue,
      );
      expect(
        container.read(tripActionControllerProvider).value,
        'invitation-declined',
      );
    });
  });
}
