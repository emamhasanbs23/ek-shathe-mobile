import 'package:ek_shathe_mobile/features/trips/data/models/trip_member_dto.dart';

/// Prefer API-provided name; fall back to a stable label.
String userDisplayName(int userId, {String? userName}) {
  final name = userName?.trim();
  if (name != null && name.isNotEmpty) return name;
  return 'User #$userId';
}

Map<int, String> memberNameMap(Iterable<TripMemberDto> members) {
  return {
    for (final member in members)
      member.userId: userDisplayName(member.userId, userName: member.userName),
  };
}

String nameForUser(int userId, Map<int, String> names) {
  return names[userId] ?? 'User #$userId';
}
