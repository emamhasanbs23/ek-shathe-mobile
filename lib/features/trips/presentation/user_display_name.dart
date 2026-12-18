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

/// Data class for member display info (name + avatar).
class MemberDisplayInfo {
  const MemberDisplayInfo({required this.name, this.avatarUrl});

  final String name;
  final String? avatarUrl;
}

/// Returns a map of userId -> MemberDisplayInfo for quick lookup.
Map<int, MemberDisplayInfo> memberInfoMap(Iterable<TripMemberDto> members) {
  return {
    for (final member in members)
      member.userId: MemberDisplayInfo(
        name: userDisplayName(member.userId, userName: member.userName),
        avatarUrl: member.avatarUrl,
      ),
  };
}

/// Gets display info for a user, with fallback.
MemberDisplayInfo infoForUser(int userId, Map<int, MemberDisplayInfo> info) {
  return info[userId] ?? MemberDisplayInfo(name: 'User #$userId');
}
