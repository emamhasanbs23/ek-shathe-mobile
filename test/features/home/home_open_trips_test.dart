import 'package:ek_shathe_mobile/features/home/presentation/home_tab_page.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/trip_dto.dart';
import 'package:flutter_test/flutter_test.dart';

TripDto _trip(int id, String status, int day, {int organizerId = 1}) => TripDto(
  id: id,
  destination: 'Place $id',
  startDate: DateTime.utc(2027, 1, day),
  endDate: DateTime.utc(2027, 1, day + 2),
  capacity: 6,
  organizerId: organizerId,
  status: status,
  memberCount: 2,
  seatsLeft: 4,
);

void main() {
  test('Home shows at most two open trips, soonest first', () {
    final trips = [
      _trip(1, 'OPEN', 20),
      _trip(2, 'COMPLETED', 1),
      _trip(3, 'OPEN', 5),
      _trip(4, 'CANCELLED', 2),
      _trip(5, 'OPEN', 10),
      _trip(6, 'STARTED', 3),
    ];
    expect(HomeTabPage.openTripsOf(trips, userId: 1).map((t) => t.id), [3, 5]);
  });

  test('no open trips gives an empty list', () {
    expect(
      HomeTabPage.openTripsOf([_trip(1, 'COMPLETED', 1)], userId: 1),
      isEmpty,
    );
  });

  test('open trips the user only joined are left out', () {
    final trips = [_trip(1, 'OPEN', 5, organizerId: 2), _trip(2, 'OPEN', 8)];
    expect(HomeTabPage.openTripsOf(trips, userId: 1).map((t) => t.id), [2]);
  });

  test('no signed-in user shows nothing', () {
    expect(HomeTabPage.openTripsOf([_trip(1, 'OPEN', 5)]), isEmpty);
  });
}
