import 'package:ek_shathe_mobile/core/theme/app_theme.dart';
import 'package:ek_shathe_mobile/features/auth/domain/entities/auth_user.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/riverpod/auth_providers.dart';
import 'package:ek_shathe_mobile/features/settlements/presentation/riverpod/settlement_providers.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/trip_dto.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/trip_invitation_dto.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/trip_member_dto.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/riverpod/trip_providers.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/trip_detail_page.dart';
import 'package:ek_shathe_mobile/l10n/generated/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

const _tripId = 7;
const _organizerId = 2;

TripDto _trip({int seatsLeft = 1, String status = 'OPEN'}) => TripDto(
  id: _tripId,
  title: "Let's explore Kushtia!",
  destination: 'Kushtia',
  origin: 'Dhaka',
  startDate: DateTime.utc(2026, 12, 25),
  endDate: DateTime.utc(2026, 12, 30),
  capacity: 3,
  organizerId: _organizerId,
  status: status,
  memberCount: 3 - seatsLeft,
  seatsLeft: seatsLeft,
);

TripMemberDto _member(int userId, String name, String role) => TripMemberDto(
  id: userId,
  tripId: _tripId,
  userId: userId,
  userName: name,
  role: role,
  status: 'ACTIVE',
);

TripInvitationDto _invitation() => const TripInvitationDto(
  id: 3,
  tripId: _tripId,
  invitedUserId: 9,
  invitedBy: _organizerId,
  userName: 'Zed Invitee',
  status: 'PENDING',
);

Future<void> _pump(
  WidgetTester tester, {
  required int viewerId,
  required TripViewerRole role,
  TripDto? trip,
  TripInvitationDto? myInvitation,
  List<TripInvitationDto> pendingInvitations = const [],
}) async {
  tester.view
    ..physicalSize = const Size(412, 1400)
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  final view = TripDetailView(
    trip: trip ?? _trip(),
    members: [
      _member(_organizerId, 'Shakib Al Hasan', 'ORGANIZER'),
      _member(1, 'Emam Hasan Bijoy', 'MEMBER'),
    ],
    pendingRequests: const [],
    role: role,
    pendingInvitations: pendingInvitations,
    myInvitation: myInvitation,
  );

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        currentUserProvider.overrideWith(
          (ref) async => AuthUser(id: '$viewerId', email: 'a@x.com'),
        ),
        tripDetailProvider(_tripId).overrideWith((ref) async => view),
        tripSettlementProvider(_tripId).overrideWith((ref) async => null),
      ],
      child: ScreenUtilInit(
        designSize: const Size(412, 1400),
        builder: (_, _) => MaterialApp(
          theme: AppTheme.light(),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const TripDetailPage(tripId: _tripId),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('the organizer of an open trip sees Invite people', (
    tester,
  ) async {
    await _pump(
      tester,
      viewerId: _organizerId,
      role: TripViewerRole.organizer,
      pendingInvitations: [_invitation()],
    );

    expect(find.text('Invite people'), findsOneWidget);
    expect(find.text('Invited'), findsOneWidget);
    expect(find.text('Zed Invitee'), findsOneWidget);
  });

  testWidgets('a plain member does not get the invite option', (tester) async {
    await _pump(tester, viewerId: 1, role: TripViewerRole.member);

    expect(find.text('Invite people'), findsNothing);
  });

  testWidgets('an invited non-member sees Accept and Decline', (tester) async {
    await _pump(
      tester,
      viewerId: 9,
      role: TripViewerRole.nonMember,
      myInvitation: _invitation(),
    );

    // The organizer is named as the inviter.
    expect(find.text('Shakib Al Hasan invited you'), findsOneWidget);
    expect(find.text('Accept'), findsOneWidget);
    expect(find.text('Decline'), findsOneWidget);
    // The generic join-request form is replaced by the invitation.
    expect(find.text('Request to join'), findsNothing);
  });

  testWidgets('a full trip keeps Decline but hides Accept', (tester) async {
    await _pump(
      tester,
      viewerId: 9,
      role: TripViewerRole.nonMember,
      trip: _trip(seatsLeft: 0),
      myInvitation: _invitation(),
    );

    expect(find.text('Accept'), findsNothing);
    expect(find.text('Decline'), findsOneWidget);
    expect(
      find.text(
        "This trip is full right now, so the invitation can't be accepted.",
      ),
      findsOneWidget,
    );
  });

  testWidgets('declining asks for confirmation first', (tester) async {
    await _pump(
      tester,
      viewerId: 9,
      role: TripViewerRole.nonMember,
      myInvitation: _invitation(),
    );

    await tester.tap(find.text('Decline'));
    await tester.pumpAndSettle();
    expect(find.text('Decline this invitation?'), findsOneWidget);

    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('Decline this invitation?'), findsNothing);
  });

  testWidgets('withdrawing an invitation asks for confirmation', (
    tester,
  ) async {
    await _pump(
      tester,
      viewerId: _organizerId,
      role: TripViewerRole.organizer,
      pendingInvitations: [_invitation()],
    );

    await tester.ensureVisible(find.text('Withdraw'));
    await tester.tap(find.text('Withdraw'));
    await tester.pumpAndSettle();
    expect(find.text('Withdraw invitation?'), findsOneWidget);
  });
}
