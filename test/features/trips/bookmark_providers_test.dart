import 'dart:convert';

import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/storage/secure_storage_service.dart';
import 'package:ek_shathe_mobile/core/storage/storage_keys.dart';
import 'package:ek_shathe_mobile/features/auth/domain/entities/auth_user.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/riverpod/auth_providers.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/trip_dto.dart';
import 'package:ek_shathe_mobile/features/trips/domain/repositories/trip_repository.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/riverpod/bookmark_providers.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/riverpod/trip_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements TripRepository {}

class _MockStorage extends Mock implements SecureStorageService {}

TripDto _trip(int id) => TripDto(
  id: id,
  destination: 'Place $id',
  startDate: DateTime.utc(2027),
  endDate: DateTime.utc(2027, 1, 3),
  capacity: 4,
  organizerId: 1,
  status: 'OPEN',
  memberCount: 1,
  seatsLeft: 3,
);

void main() {
  late _MockRepo repo;
  late _MockStorage storage;

  ProviderContainer makeContainer() {
    final container = ProviderContainer(
      overrides: [
        tripRepositoryProvider.overrideWithValue(repo),
        secureStorageServiceProvider.overrideWithValue(storage),
        currentUserProvider.overrideWith(
          (ref) async => const AuthUser(id: '5', email: 'a@x.com'),
        ),
      ],
    );
    addTearDown(container.dispose);
    return container;
  }

  /// Waits for the user, then the bookmark list.
  Future<List<TripDto>> load(ProviderContainer c) async {
    await c.read(currentUserProvider.future);
    return await c.read(bookmarkedTripsProvider.future);
  }

  setUp(() {
    repo = _MockRepo();
    storage = _MockStorage();
    when(() => storage.read(any())).thenAnswer((_) async => null);
    when(() => storage.delete(any())).thenAnswer((_) async {});
  });

  test('loads saved trips from the API', () async {
    when(() => repo.listBookmarks()).thenAnswer((_) async => Right([_trip(7)]));
    final c = makeContainer();
    expect((await load(c)).map((t) => t.id), [7]);
  });

  test('toggle saves optimistically and calls the API', () async {
    when(() => repo.listBookmarks()).thenAnswer((_) async => const Right([]));
    when(
      () => repo.setBookmarked(tripId: 3, bookmarked: true),
    ).thenAnswer((_) async => const Right(null));
    final c = makeContainer();
    await load(c);

    final failure = await c
        .read(bookmarkedTripsProvider.notifier)
        .toggle(_trip(3));
    expect(failure, isNull);
    expect(c.read(bookmarkedTripsProvider.notifier).isBookmarked(3), isTrue);
  });

  test(
    'toggle rolls back and returns the failure when the API fails',
    () async {
      when(
        () => repo.listBookmarks(),
      ).thenAnswer((_) async => Right([_trip(3)]));
      when(
        () => repo.setBookmarked(tripId: 3, bookmarked: false),
      ).thenAnswer((_) async => const Left(NoConnectionFailure()));
      final c = makeContainer();
      await load(c);

      final failure = await c
          .read(bookmarkedTripsProvider.notifier)
          .toggle(_trip(3));
      expect(failure, isA<NoConnectionFailure>());
      expect(c.read(bookmarkedTripsProvider.notifier).isBookmarked(3), isTrue);
    },
  );

  test('uploads old device bookmarks once, then deletes them', () async {
    const key = '${StorageKeys.bookmarkedTripsPrefix}5';
    when(() => storage.read(key)).thenAnswer(
      (_) async => jsonEncode([_trip(2).toJson(), _trip(1).toJson()]),
    );
    when(
      () => repo.setBookmarked(tripId: any(named: 'tripId'), bookmarked: true),
    ).thenAnswer((_) async => const Right(null));
    when(
      () => repo.listBookmarks(),
    ).thenAnswer((_) async => Right([_trip(2), _trip(1)]));
    final c = makeContainer();
    await load(c);

    // Oldest first, so trip 2 (newest locally) stays newest on the server.
    verifyInOrder([
      () => repo.setBookmarked(tripId: 1, bookmarked: true),
      () => repo.setBookmarked(tripId: 2, bookmarked: true),
    ]);
    verify(() => storage.delete(key)).called(1);
  });
}
