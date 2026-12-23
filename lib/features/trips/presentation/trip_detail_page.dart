import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/router/app_routes.dart';
import 'package:ek_shathe_mobile/core/theme/app_palette.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/surface_roles.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:ek_shathe_mobile/core/widgets/app_button.dart';
import 'package:ek_shathe_mobile/core/widgets/error_state.dart';
import 'package:ek_shathe_mobile/core/widgets/member_avatar.dart';
import 'package:ek_shathe_mobile/core/widgets/shimmer_loading.dart';
import 'package:ek_shathe_mobile/core/widgets/trip_card.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/riverpod/auth_providers.dart';
import 'package:ek_shathe_mobile/features/expenses/data/models/expense_dto.dart';
import 'package:ek_shathe_mobile/features/expenses/presentation/riverpod/expense_providers.dart';
import 'package:ek_shathe_mobile/features/settlements/presentation/riverpod/settlement_providers.dart';
import 'package:ek_shathe_mobile/features/settlements/presentation/widgets/end_trip_confirm_dialog.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/join_request_dto.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/trip_dto.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/trip_member_dto.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/riverpod/trip_providers.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/user_display_name.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/widgets/cancel_trip_confirm_dialog.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/widgets/detail_kit.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/widgets/invitation_widgets.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/widgets/invite_users_sheet.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/widgets/trip_page_header.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

const _moneyStatuses = {'STARTED', 'SETTLING', 'COMPLETED'};

String _routeLabel(TripDto trip) {
  final origin = trip.origin?.trim();
  if (origin == null || origin.isEmpty) return trip.destination;
  return '$origin → ${trip.destination}';
}

String _datesLabel(TripDto trip) {
  final start = trip.startDate;
  final end = trip.endDate;
  if (start.year != end.year) {
    return '${DateFormat.yMMMd().format(start)} – '
        '${DateFormat.yMMMd().format(end)}';
  }
  if (start.month == end.month) {
    if (start.day == end.day) return DateFormat.yMMMd().format(start);
    return '${DateFormat.MMMd().format(start)} – '
        '${DateFormat.d().format(end)}, ${DateFormat.y().format(end)}';
  }
  return '${DateFormat.MMMd().format(start)} – '
      '${DateFormat.MMMd().format(end)}, ${DateFormat.y().format(end)}';
}

class TripDetailPage extends ConsumerStatefulWidget {
  const TripDetailPage({required this.tripId, super.key});

  final int tripId;

  @override
  ConsumerState<TripDetailPage> createState() => _TripDetailPageState();
}

class _TripDetailPageState extends ConsumerState<TripDetailPage> {
  final _joinMessageController = TextEditingController();

  @override
  void dispose() {
    _joinMessageController.dispose();
    super.dispose();
  }

  Future<void> _runAction(Future<bool> Function() action) async {
    final before = ref.read(tripActionControllerProvider);
    final ok = await action();
    if (!mounted) return;
    if (ok) {
      final after = ref.read(tripActionControllerProvider);
      // Only trust the marker if this action is the one that set it (the
      // settlement actions run through here too and leave it untouched).
      final marker = identical(before, after) ? null : after.value;
      final language = context.language;
      final message = switch (marker) {
        'invitation-accepted' => language.tripsInvitationAcceptedToast,
        'invitation-declined' => language.tripsInvitationDeclinedToast,
        'invitation-cancelled' => language.tripsInviteWithdrawnToast,
        _ => language.tripsActionSuccess,
      };
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
      return;
    }
    final err = ref.read(tripActionControllerProvider).error;
    final message = err is Failure
        ? err.toMessage(context)
        : context.language.errorUnexpected;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final detailAsync = ref.watch(tripDetailProvider(widget.tripId));
    final actionBusy =
        ref.watch(tripActionControllerProvider).isLoading ||
        ref.watch(settlementActionControllerProvider).isLoading;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: context.isDarkMode
          ? SystemUiOverlayStyle.light
          : SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: context.pageBackground,
        body: detailAsync.when(
          loading: () => const _TripDetailSkeleton(),
          error: (error, _) => Stack(
            children: [
              ErrorState(
                title: context.language.errorTitle,
                message: error is Failure
                    ? error.toMessage(context)
                    : context.language.errorUnexpected,
                onRetry: () =>
                    ref.invalidate(tripDetailProvider(widget.tripId)),
              ),
              Positioned(
                top: MediaQuery.paddingOf(context).top + AppSize.spaceMd,
                left: tripPageGutter,
                child: const DetailBackButton(),
              ),
            ],
          ),
          data: (detail) => _TripDetailContent(
            detail: detail,
            tripId: widget.tripId,
            actionBusy: actionBusy,
            joinMessageController: _joinMessageController,
            onRunAction: _runAction,
          ),
        ),
      ),
    );
  }
}

class _TripDetailContent extends ConsumerWidget {
  const _TripDetailContent({
    required this.detail,
    required this.tripId,
    required this.actionBusy,
    required this.joinMessageController,
    required this.onRunAction,
  });

  final TripDetailView detail;
  final int tripId;
  final bool actionBusy;
  final TextEditingController joinMessageController;
  final Future<void> Function(Future<bool> Function()) onRunAction;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trip = detail.trip;
    final isOrganizer = detail.role == TripViewerRole.organizer;
    final isMember = isOrganizer || detail.role == TripViewerRole.member;
    final showMoney = isMember && _moneyStatuses.contains(trip.status);
    final userId = int.tryParse(ref.watch(currentUserProvider).value?.id ?? '');

    final settlementAsync = ref.watch(tripSettlementProvider(tripId));
    final settlement = settlementAsync.value;
    // Same rule as the API (active member, ledger not yet settled), limited
    // to started trips. Wait for the settlement check so the button does not
    // flash in and out.
    final canAddExpense =
        isMember &&
        trip.status == 'STARTED' &&
        settlementAsync.hasValue &&
        settlement == null;
    final allConfirmed =
        settlement != null &&
        (settlement.settlements.isEmpty ||
            settlement.settlements.every(
              (s) => s.payment?.status == 'CONFIRMED',
            ));
    // Ledger data is members-only, so only ask for it when it will show.
    final expenses = showMoney
        ? ref.watch(tripExpensesProvider(tripId)).value
        : null;
    final balances = showMoney
        ? ref.watch(tripBalancesProvider(tripId)).value
        : null;
    final description = trip.description?.trim() ?? '';
    // An invited non-member sees the invitation instead of the join form.
    // The card itself disables Accept when the trip is full or closed, but
    // Decline stays available so the invitation can always be answered.
    final invitation = detail.role == TripViewerRole.nonMember
        ? detail.myInvitation
        : null;
    final showInvitation = invitation != null;
    final inviter = invitation == null
        ? null
        : detail.members
              .where((m) => m.userId == invitation.invitedBy)
              .firstOrNull;

    final gap = SizedBox(height: AppSize.spaceMd);

    return RefreshIndicator(
      onRefresh: () async {
        ref.invalidate(tripDetailProvider(tripId));
        if (showMoney) {
          ref
            ..invalidate(tripExpensesProvider(tripId))
            ..invalidate(tripBalancesProvider(tripId));
        }
      },
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.only(
          bottom: MediaQuery.paddingOf(context).bottom + AppSize.space2xl,
        ),
        children: [
          _CoverAndSummary(trip: trip),
          Padding(
            padding: EdgeInsets.fromLTRB(
              tripPageGutter,
              AppSize.spaceMd,
              tripPageGutter,
              0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (invitation != null) ...[
                  InvitationCard(
                    invitation: invitation,
                    inviterName: userDisplayName(
                      invitation.invitedBy,
                      userName: inviter?.userName,
                    ),
                    inviterAvatarUrl: inviter?.avatarUrl,
                    seatsLeft: trip.seatsLeft,
                    tripOpen: trip.status == 'OPEN',
                    actionBusy: actionBusy,
                    onAccept: () => onRunAction(
                      () => ref
                          .read(tripActionControllerProvider.notifier)
                          .acceptInvitation(
                            tripId: tripId,
                            invitationId: invitation.id,
                          ),
                    ),
                    onDecline: () => onRunAction(
                      () => ref
                          .read(tripActionControllerProvider.notifier)
                          .declineInvitation(
                            tripId: tripId,
                            invitationId: invitation.id,
                          ),
                    ),
                  ),
                  gap,
                ],
                if (trip.status == 'SETTLING' ||
                    trip.status == 'COMPLETED') ...[
                  _LifecycleBanner(trip: trip, allConfirmed: allConfirmed),
                  gap,
                ],
                if (description.isNotEmpty) ...[
                  _AboutCard(description: description),
                  gap,
                ],
                if (showMoney) ...[
                  _MoneyCards(
                    tripId: tripId,
                    expenses: expenses,
                    myBalance: userId == null
                        ? null
                        : balances
                              ?.where((b) => b.userId == userId)
                              .firstOrNull,
                    balancesLoaded: balances != null,
                  ),
                  gap,
                ],
                if (canAddExpense) ...[
                  AppButton(
                    label: context.language.expensesCreateTitle,
                    color: AppPalette.accent,
                    onPressed: () => context.push(
                      AppRoutePaths.tripExpenseCreatePath(tripId),
                    ),
                  ),
                  gap,
                ],
                if (isOrganizer &&
                    (trip.status == 'STARTED' ||
                        trip.status == 'SETTLING')) ...[
                  _OrganizerLifecycleAction(
                    trip: trip,
                    tripId: tripId,
                    actionBusy: actionBusy,
                    allConfirmed: allConfirmed,
                    onRunAction: onRunAction,
                  ),
                  gap,
                ],
                if (isOrganizer && trip.status == 'OPEN') ...[
                  _PendingRequestsSection(
                    requests: detail.pendingRequests,
                    tripId: tripId,
                    actionBusy: actionBusy,
                    onRunAction: onRunAction,
                  ),
                  gap,
                  InvitedPeopleSection(
                    invitations: detail.pendingInvitations,
                    seatsLeft: trip.seatsLeft,
                    actionBusy: actionBusy,
                    onInvite: () => showInviteUsersSheet(
                      context,
                      tripId: tripId,
                      seatsLeft: trip.seatsLeft,
                    ),
                    onWithdraw: (invitation) => onRunAction(
                      () => ref
                          .read(tripActionControllerProvider.notifier)
                          .cancelInvitation(
                            tripId: tripId,
                            invitationId: invitation.id,
                          ),
                    ),
                  ),
                  gap,
                ],
                _MembersCard(
                  members: detail.members,
                  capacity: trip.capacity,
                  userId: userId,
                ),
                if (detail.role == TripViewerRole.nonMember &&
                    !showInvitation) ...[
                  gap,
                  _JoinRequestSection(
                    trip: trip,
                    tripId: tripId,
                    myRequest: detail.myJoinRequest,
                    actionBusy: actionBusy,
                    controller: joinMessageController,
                    onRunAction: onRunAction,
                  ),
                ],
                if (isOrganizer && trip.status == 'OPEN') ...[
                  SizedBox(height: AppSize.spaceLg),
                  _OrganizerOpenTripActions(
                    memberCount: trip.memberCount,
                    tripId: tripId,
                    actionBusy: actionBusy,
                    onRunAction: onRunAction,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Cover + summary card
// ─────────────────────────────────────────────────────────────────────────────

class _CoverAndSummary extends StatelessWidget {
  const _CoverAndSummary({required this.trip});

  final TripDto trip;

  Future<void> _share(BuildContext context, String title) async {
    final messenger = ScaffoldMessenger.of(context);
    final copied = context.language.tripShareCopied;
    await Clipboard.setData(
      ClipboardData(text: '$title\n${_routeLabel(trip)}\n${_datesLabel(trip)}'),
    );
    messenger.showSnackBar(SnackBar(content: Text(copied)));
  }

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    final coverHeight = top + 150.h;
    final overlap = 44.h;
    final title = tripDisplayName(trip) ?? trip.destination;
    final ink = context.isDarkMode
        ? Colors.white.withValues(alpha: 0.12)
        : Colors.black.withValues(alpha: 0.08);

    return Stack(
      children: [
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          height: coverHeight,
          child: ColoredBox(
            color: tripCoverColor(context, trip),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.network(
                  oddTripImageUrl,
                  fit: BoxFit.cover,
                  frameBuilder: (context, child, frame, wasSyncLoaded) =>
                      wasSyncLoaded || frame != null
                      ? child
                      : _CoverIcon(ink: ink),
                  errorBuilder: (context, error, stackTrace) =>
                      _CoverIcon(ink: ink),
                ),
                // Darkens the top edge so the back and share buttons read.
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.center,
                      colors: [
                        Colors.black.withValues(alpha: 0.3),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Positioned(
          top: top + AppSize.spaceMd,
          left: tripPageGutter,
          child: const DetailBackButton(),
        ),
        Positioned(
          top: top + AppSize.spaceMd,
          right: tripPageGutter,
          child: SquareIconButton(
            icon: Icons.ios_share_rounded,
            tooltip: context.language.tripShare,
            size: 40.r,
            onPressed: () => _share(context, title),
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(
            tripPageGutter,
            coverHeight - overlap,
            tripPageGutter,
            0,
          ),
          child: _SummaryCard(trip: trip, title: title),
        ),
      ],
    );
  }
}

/// Landscape icon on the pastel cover, while the photo loads or if it fails.
class _CoverIcon extends StatelessWidget {
  const _CoverIcon({required this.ink});

  final Color ink;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: const Alignment(0.75, 0.1),
      child: Icon(Icons.landscape_rounded, size: 96.sp, color: ink),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.trip, required this.title});

  final TripDto trip;
  final String title;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;
    final language = context.language;
    final days = trip.endDate.difference(trip.startDate).inDays + 1;

    Widget info(IconData icon, String text) => Row(
      children: [
        Icon(icon, size: 15.sp, color: colors.textSecondary),
        SizedBox(width: AppSize.spaceXs),
        Expanded(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: textStyles.bodyMedium.copyWith(color: colors.textSecondary),
          ),
        ),
      ],
    );

    return Container(
      padding: EdgeInsets.all(AppSize.spaceLg),
      decoration: BoxDecoration(
        color: context.raisedSurface,
        borderRadius: BorderRadius.circular(AppSize.radius),
        border: Border.all(color: colors.outlineVariant.withValues(alpha: 0.4)),
        boxShadow: [
          BoxShadow(
            color: colors.shadow.withValues(alpha: 0.06),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _StatusPill(status: trip.status),
          SizedBox(height: AppSize.spaceSm),
          Text(
            title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: textStyles.titleLarge.copyWith(
              fontWeight: FontWeight.w800,
              letterSpacing: -0.3,
              color: context.brandAccent,
            ),
          ),
          SizedBox(height: AppSize.spaceSm),
          info(Icons.place_outlined, _routeLabel(trip)),
          SizedBox(height: AppSize.spaceXs),
          info(Icons.calendar_today_outlined, _datesLabel(trip)),
          SizedBox(height: AppSize.spaceLg),
          Row(
            children: [
              _StatTile(
                value: '${trip.memberCount}/${trip.capacity}',
                label: language.tripStatMembers,
              ),
              SizedBox(width: AppSize.spaceSm),
              _StatTile(
                value: '${trip.seatsLeft}',
                label: language.tripStatSeatsLeft(trip.seatsLeft),
                valueColor: trip.seatsLeft > 0 ? null : colors.error,
              ),
              SizedBox(width: AppSize.spaceSm),
              _StatTile(
                value: language.tripCardDays(days),
                label: language.tripStatDuration,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.status});

  final String status;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final language = context.language;
    final (label, color) = switch (status.toUpperCase()) {
      'OPEN' => (language.tripStatusOpen, colors.info),
      'STARTED' => (language.tripStatusStarted, colors.success),
      'SETTLING' => (language.tripStatusSettling, colors.warning),
      'COMPLETED' => (language.tripStatusCompleted, colors.textSecondary),
      'CANCELLED' => (language.tripStatusCancelled, colors.error),
      _ => (status, colors.textSecondary),
    };
    return DetailPill(label: label, color: color, dot: true);
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.value, required this.label, this.valueColor});

  final String value;
  final String label;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppSize.spaceSm,
          vertical: AppSize.spaceMd,
        ),
        decoration: BoxDecoration(
          color: context.pageBackground,
          borderRadius: BorderRadius.circular(AppSize.radius),
        ),
        child: Column(
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                value,
                maxLines: 1,
                style: context.textStyle.titleMedium.copyWith(
                  fontWeight: FontWeight.w800,
                  color: valueColor ?? context.brandAccent,
                ),
              ),
            ),
            SizedBox(height: AppSize.spaceXxs),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.textStyle.labelSmall.copyWith(
                color: context.color.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Lifecycle banner, about
// ─────────────────────────────────────────────────────────────────────────────

class _LifecycleBanner extends StatelessWidget {
  const _LifecycleBanner({required this.trip, required this.allConfirmed});

  final TripDto trip;
  final bool allConfirmed;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final language = context.language;

    if (trip.status == 'COMPLETED') {
      return DetailBanner(
        icon: Icons.check_circle_outline_rounded,
        message: language.tripsCompletedBanner,
        color: colors.textSecondary,
      );
    }
    return DetailBanner(
      icon: allConfirmed ? Icons.verified_outlined : Icons.payments_outlined,
      message: allConfirmed
          ? language.tripsAllSettledBanner
          : language.tripsSettlingBanner,
      color: allConfirmed ? colors.success : colors.warning,
    );
  }
}

class _AboutCard extends StatelessWidget {
  const _AboutCard({required this.description});

  final String description;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    return GroupCard(
      padding: EdgeInsets.all(AppSize.spaceLg),
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.language.tripAboutTitle,
              style: context.textStyle.titleSmall.copyWith(
                fontWeight: FontWeight.w700,
                color: colors.textPrimary,
              ),
            ),
            SizedBox(height: AppSize.spaceXs),
            Text(
              description,
              style: context.textStyle.bodyMedium.copyWith(
                color: colors.textSecondary,
                height: 1.5,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Expenses / settlements shortcuts
// ─────────────────────────────────────────────────────────────────────────────

class _MoneyCards extends StatelessWidget {
  const _MoneyCards({
    required this.tripId,
    required this.expenses,
    required this.myBalance,
    required this.balancesLoaded,
  });

  final int tripId;
  final List<ExpenseDto>? expenses;
  final BalanceDto? myBalance;
  final bool balancesLoaded;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final language = context.language;
    final list = expenses;

    final total = list?.fold<BigInt>(
      BigInt.zero,
      (sum, e) => sum + (BigInt.tryParse(e.amount) ?? BigInt.zero),
    );

    final net = BigInt.tryParse(myBalance?.net ?? '');
    // Amount on top, who-owes-whom under it, like the expenses card.
    final (String amount, String? position, Color? amountColor) = switch (net) {
      _ when !balancesLoaded => ('—', null, null),
      null => (bdtCompact('0'), language.settlementsAllSquare, null),
      final n when n < BigInt.zero => (
        bdtCompact((-n).toString()),
        language.settlementsYouOweLabel,
        colors.error,
      ),
      final n when n > BigInt.zero => (
        bdtCompact(n.toString()),
        language.settlementsYouGetBackLabel,
        colors.success,
      ),
      _ => (bdtCompact('0'), language.settlementsAllSquare, colors.success),
    };

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: _ShortcutCard(
              navy: true,
              icon: Icons.receipt_long_rounded,
              iconColor: Colors.white,
              label: language.expensesTitle,
              value: total == null ? '—' : bdtCompact(total.toString()),
              caption: list == null
                  ? null
                  : language.expensesCount(list.length),
              onTap: () => context.push(AppRoutePaths.tripExpensesPath(tripId)),
            ),
          ),
          SizedBox(width: AppSize.spaceMd),
          Expanded(
            child: _ShortcutCard(
              navy: false,
              icon: Icons.swap_horiz_rounded,
              iconColor: AppPalette.accent,
              label: language.settlementsTitle,
              value: amount,
              valueColor: amountColor,
              caption: position,
              onTap: () => context.push(AppRoutePaths.tripBalancesPath(tripId)),
            ),
          ),
        ],
      ),
    );
  }
}

class _ShortcutCard extends StatelessWidget {
  const _ShortcutCard({
    required this.navy,
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
    required this.onTap,
    this.caption,
    this.valueColor,
  });

  final bool navy;
  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;
  final String? caption;
  final Color? valueColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;
    final radius = BorderRadius.circular(AppSize.radius);
    final fg = navy ? Colors.white : colors.textPrimary;
    final muted = navy
        ? Colors.white.withValues(alpha: 0.7)
        : colors.textSecondary;

    return Material(
      color: navy ? NavyCard.background(context) : context.raisedSurface,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: navy
            ? BorderSide.none
            : BorderSide(color: colors.outlineVariant.withValues(alpha: 0.4)),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(AppSize.spaceMd),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  TintedIcon(
                    icon: icon,
                    color: iconColor,
                    size: 36.r,
                    background: navy
                        ? Colors.white.withValues(alpha: 0.14)
                        : null,
                  ),
                  const Spacer(),
                  Icon(Icons.chevron_right_rounded, size: 20.sp, color: muted),
                ],
              ),
              SizedBox(height: AppSize.spaceMd),
              Text(
                label,
                style: textStyles.bodySmall.copyWith(
                  color: muted,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: AppSize.spaceXxs),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(
                  value,
                  maxLines: 1,
                  style: textStyles.titleLarge.copyWith(
                    color: valueColor ?? fg,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              if (caption != null)
                Text(
                  caption!,
                  style: textStyles.labelSmall.copyWith(color: muted),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Organizer actions
// ─────────────────────────────────────────────────────────────────────────────

class _OrganizerLifecycleAction extends ConsumerWidget {
  const _OrganizerLifecycleAction({
    required this.trip,
    required this.tripId,
    required this.actionBusy,
    required this.allConfirmed,
    required this.onRunAction,
  });

  final TripDto trip;
  final int tripId;
  final bool actionBusy;
  final bool allConfirmed;
  final Future<void> Function(Future<bool> Function()) onRunAction;

  Future<void> _endAndSettle(BuildContext context, WidgetRef ref) async {
    final language = context.language;
    final confirmed = await showEndTripConfirmDialog(context);
    if (!confirmed || !context.mounted) return;
    final result = await ref
        .read(settlementActionControllerProvider.notifier)
        .generate(tripId);
    if (!context.mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    if (result == null) {
      final err = ref.read(settlementActionControllerProvider).error;
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            err is Failure ? err.toMessage(context) : language.errorUnexpected,
          ),
        ),
      );
    } else {
      messenger.showSnackBar(
        SnackBar(content: Text(language.settlementsGenerated)),
      );
      ref.invalidate(tripDetailProvider(tripId));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final language = context.language;

    if (trip.status == 'STARTED') {
      return AppButton(
        label: language.tripsEndAndSettle,
        busy: actionBusy,
        onPressed: actionBusy ? null : () => _endAndSettle(context, ref),
      );
    }
    return AppButton(
      label: language.tripsCompleteTrip,
      color: context.color.success,
      busy: actionBusy,
      onPressed: actionBusy || !allConfirmed
          ? null
          : () => onRunAction(
              () => ref
                  .read(tripActionControllerProvider.notifier)
                  .completeTrip(tripId: tripId),
            ),
    );
  }
}

class _OrganizerOpenTripActions extends ConsumerWidget {
  const _OrganizerOpenTripActions({
    required this.tripId,
    required this.memberCount,
    required this.actionBusy,
    required this.onRunAction,
  });

  final int tripId;
  final int memberCount;
  final bool actionBusy;
  final Future<void> Function(Future<bool> Function()) onRunAction;

  Future<void> _cancelTrip(BuildContext context, WidgetRef ref) async {
    final confirmed = await showCancelTripConfirmDialog(context);
    if (!confirmed || !context.mounted) return;
    await onRunAction(
      () => ref
          .read(tripActionControllerProvider.notifier)
          .updateStatus(tripId: tripId, status: 'CANCELLED'),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.color;
    final language = context.language;
    final canStart = memberCount >= 2;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppButton(
          label: language.tripsStartTrip,
          onPressed: actionBusy || !canStart
              ? null
              : () => onRunAction(
                  () => ref
                      .read(tripActionControllerProvider.notifier)
                      .updateStatus(tripId: tripId, status: 'STARTED'),
                ),
        ),
        if (!canStart) ...[
          SizedBox(height: AppSize.spaceXs),
          Text(
            language.tripsStartNeedsMembers,
            textAlign: TextAlign.center,
            style: context.textStyle.bodySmall.copyWith(
              color: colors.textSecondary,
            ),
          ),
        ],
        SizedBox(height: AppSize.spaceSm),
        AppButton(
          label: language.tripsCancelTrip,
          color: colors.error,
          outlined: true,
          onPressed: actionBusy ? null : () => _cancelTrip(context, ref),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Members
// ─────────────────────────────────────────────────────────────────────────────

class _MembersCard extends StatelessWidget {
  const _MembersCard({
    required this.members,
    required this.capacity,
    required this.userId,
  });

  final List<TripMemberDto> members;
  final int capacity;
  final int? userId;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;
    final language = context.language;
    // Host first, then everyone else in join order.
    final sorted = [
      ...members.where((m) => m.role == 'ORGANIZER'),
      ...members.where((m) => m.role != 'ORGANIZER'),
    ];

    return GroupCard(
      dividerIndent: AppSize.spaceLg,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppSize.spaceLg,
            vertical: AppSize.spaceMd,
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  language.tripsMembersTitle,
                  style: textStyles.titleSmall.copyWith(
                    fontWeight: FontWeight.w700,
                    color: colors.textPrimary,
                  ),
                ),
              ),
              Text(
                language.tripMembersOf(members.length, capacity),
                style: textStyles.labelMedium.copyWith(
                  color: colors.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        for (final member in sorted)
          _MemberRow(member: member, isMe: member.userId == userId),
      ],
    );
  }
}

class _MemberRow extends StatelessWidget {
  const _MemberRow({required this.member, required this.isMe});

  final TripMemberDto member;
  final bool isMe;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;
    final language = context.language;
    final isOrganizer = member.role == 'ORGANIZER';
    final name = userDisplayName(member.userId, userName: member.userName);

    return InkWell(
      onTap: () => context.push(AppRoutePaths.userProfilePath(member.userId)),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppSize.spaceLg,
          vertical: AppSize.spaceMd,
        ),
        child: Row(
          children: [
            MemberAvatar(name: name, imageUrl: member.avatarUrl, size: 36),
            SizedBox(width: AppSize.spaceMd),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textStyles.titleSmall.copyWith(
                      fontWeight: FontWeight.w600,
                      color: colors.textPrimary,
                    ),
                  ),
                  Text(
                    isOrganizer
                        ? language.tripRoleOrganizer
                        : language.tripRoleMember,
                    style: textStyles.bodySmall.copyWith(
                      color: colors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            if (isOrganizer) ...[
              SizedBox(width: AppSize.spaceXs),
              DetailPill(
                label: language.tripHostTag,
                icon: Icons.star_rounded,
                color: AppPalette.accent,
              ),
            ],
            if (isMe) ...[
              SizedBox(width: AppSize.spaceXs),
              DetailPill(
                label: language.settlementsYouTag,
                color: context.brandAccent,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Join request (non-members)
// ─────────────────────────────────────────────────────────────────────────────

class _JoinRequestSection extends ConsumerWidget {
  const _JoinRequestSection({
    required this.trip,
    required this.tripId,
    required this.myRequest,
    required this.actionBusy,
    required this.controller,
    required this.onRunAction,
  });

  final TripDto trip;
  final int tripId;
  final JoinRequestDto? myRequest;
  final bool actionBusy;
  final TextEditingController controller;
  final Future<void> Function(Future<bool> Function()) onRunAction;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.color;
    final textStyles = context.textStyle;
    final language = context.language;

    if (myRequest?.status == 'PENDING') {
      return _NoticeCard(
        icon: Icons.hourglass_top_rounded,
        title: language.tripsJoinRequestPendingTitle,
        body: language.tripsJoinRequestPendingBody,
        note: myRequest!.message,
        color: colors.info,
      );
    }

    if (trip.status != 'OPEN' || trip.seatsLeft <= 0) {
      return DetailBanner(
        icon: Icons.info_outline_rounded,
        message: trip.status != 'OPEN'
            ? language.tripsJoinNotOpen
            : language.tripsJoinFull,
        color: colors.textSecondary,
      );
    }

    final fieldBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppSize.radius),
      borderSide: BorderSide(color: colors.outlineVariant),
    );

    return GroupCard(
      padding: EdgeInsets.all(AppSize.spaceLg),
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                TintedIcon(
                  icon: Icons.waving_hand_rounded,
                  color: AppPalette.accent,
                  size: 36.r,
                ),
                SizedBox(width: AppSize.spaceMd),
                Text(
                  language.tripJoinTitle,
                  style: textStyles.titleSmall.copyWith(
                    fontWeight: FontWeight.w700,
                    color: colors.textPrimary,
                  ),
                ),
              ],
            ),
            if (myRequest?.status == 'REJECTED') ...[
              SizedBox(height: AppSize.spaceMd),
              _NoticeCard(
                icon: Icons.info_outline_rounded,
                title: language.tripsJoinRequestRejectedTitle,
                body: language.tripsJoinRequestRejectedBody,
                color: colors.warning,
              ),
            ],
            SizedBox(height: AppSize.spaceMd),
            TextField(
              controller: controller,
              minLines: 2,
              maxLines: 3,
              style: textStyles.bodyMedium.copyWith(color: colors.textPrimary),
              decoration: InputDecoration(
                hintText: language.tripJoinHint,
                labelText: language.tripsJoinMessageLabel,
                filled: true,
                fillColor: context.pageBackground,
                border: fieldBorder,
                enabledBorder: fieldBorder,
              ),
            ),
            SizedBox(height: AppSize.spaceMd),
            AppButton(
              label: language.tripsRequestJoin,
              busy: actionBusy,
              onPressed: actionBusy
                  ? null
                  : () => onRunAction(
                      () => ref
                          .read(tripActionControllerProvider.notifier)
                          .join(
                            tripId: tripId,
                            message: controller.text.trim().isEmpty
                                ? null
                                : controller.text.trim(),
                          ),
                    ),
            ),
          ],
        ),
      ],
    );
  }
}

class _NoticeCard extends StatelessWidget {
  const _NoticeCard({
    required this.icon,
    required this.title,
    required this.body,
    required this.color,
    this.note,
  });

  final IconData icon;
  final String title;
  final String body;
  final String? note;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final textStyles = context.textStyle;
    final trimmed = note?.trim();

    return Container(
      padding: EdgeInsets.all(AppSize.spaceMd),
      decoration: BoxDecoration(
        color: color.withValues(alpha: context.isDarkMode ? 0.2 : 0.1),
        borderRadius: BorderRadius.circular(AppSize.radius),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 20.sp),
          SizedBox(width: AppSize.spaceSm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: textStyles.titleSmall.copyWith(
                    color: color,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: AppSize.spaceXxs),
                Text(
                  body,
                  style: textStyles.bodySmall.copyWith(
                    color: context.color.textPrimary,
                  ),
                ),
                if (trimmed != null && trimmed.isNotEmpty) ...[
                  SizedBox(height: AppSize.spaceSm),
                  Text(
                    '“$trimmed”',
                    style: textStyles.bodySmall.copyWith(
                      color: context.color.textSecondary,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Pending requests (organizer, open trip)
// ─────────────────────────────────────────────────────────────────────────────

class _PendingRequestsSection extends StatelessWidget {
  const _PendingRequestsSection({
    required this.requests,
    required this.tripId,
    required this.actionBusy,
    required this.onRunAction,
  });

  final List<JoinRequestDto> requests;
  final int tripId;
  final bool actionBusy;
  final Future<void> Function(Future<bool> Function()) onRunAction;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;
    final language = context.language;

    return GroupCard(
      dividerIndent: AppSize.spaceLg,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppSize.spaceLg,
            vertical: AppSize.spaceMd,
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  language.tripsPendingRequestsTitle,
                  style: textStyles.titleSmall.copyWith(
                    fontWeight: FontWeight.w700,
                    color: colors.textPrimary,
                  ),
                ),
              ),
              if (requests.isNotEmpty)
                DetailPill(
                  label: '${requests.length}',
                  color: AppPalette.accent,
                ),
            ],
          ),
        ),
        if (requests.isEmpty)
          Padding(
            padding: EdgeInsets.all(AppSize.spaceLg),
            child: Text(
              language.tripsNoPendingRequests,
              style: textStyles.bodyMedium.copyWith(
                color: colors.textSecondary,
              ),
            ),
          )
        else
          for (final request in requests)
            _PendingRequestRow(
              request: request,
              tripId: tripId,
              actionBusy: actionBusy,
              onRunAction: onRunAction,
            ),
      ],
    );
  }
}

class _PendingRequestRow extends ConsumerWidget {
  const _PendingRequestRow({
    required this.request,
    required this.tripId,
    required this.actionBusy,
    required this.onRunAction,
  });

  final JoinRequestDto request;
  final int tripId;
  final bool actionBusy;
  final Future<void> Function(Future<bool> Function()) onRunAction;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.color;
    final textStyles = context.textStyle;
    final language = context.language;
    final name = userDisplayName(request.userId, userName: request.userName);
    final message = request.message?.trim() ?? '';

    return Padding(
      padding: EdgeInsets.all(AppSize.spaceLg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
            onTap: () =>
                context.push(AppRoutePaths.userProfilePath(request.userId)),
            borderRadius: BorderRadius.circular(AppSize.radius),
            child: Row(
              children: [
                MemberAvatar(name: name, imageUrl: request.avatarUrl, size: 36),
                SizedBox(width: AppSize.spaceMd),
                Expanded(
                  child: Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textStyles.titleSmall.copyWith(
                      fontWeight: FontWeight.w600,
                      color: colors.textPrimary,
                    ),
                  ),
                ),
                Icon(
                  Icons.chevron_right_rounded,
                  size: 20.sp,
                  color: colors.textTertiary,
                ),
              ],
            ),
          ),
          if (message.isNotEmpty) ...[
            SizedBox(height: AppSize.spaceSm),
            Container(
              padding: EdgeInsets.all(AppSize.spaceSm),
              decoration: BoxDecoration(
                color: context.pageBackground,
                borderRadius: BorderRadius.circular(AppSize.radius),
              ),
              child: Text(
                '“$message”',
                style: textStyles.bodySmall.copyWith(
                  color: colors.textSecondary,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ],
          SizedBox(height: AppSize.spaceMd),
          Row(
            children: [
              Expanded(
                child: AppButton(
                  label: language.tripsAccept,
                  color: colors.success,
                  onPressed: actionBusy
                      ? null
                      : () => onRunAction(
                          () => ref
                              .read(tripActionControllerProvider.notifier)
                              .accept(tripId: tripId, requestId: request.id),
                        ),
                ),
              ),
              SizedBox(width: AppSize.spaceSm),
              Expanded(
                child: AppButton(
                  label: language.tripsReject,
                  outlined: true,
                  onPressed: actionBusy
                      ? null
                      : () => onRunAction(
                          () => ref
                              .read(tripActionControllerProvider.notifier)
                              .reject(tripId: tripId, requestId: request.id),
                        ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Skeleton
// ─────────────────────────────────────────────────────────────────────────────

class _TripDetailSkeleton extends StatelessWidget {
  const _TripDetailSkeleton();

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    final coverHeight = top + 150.h;
    return ListView(
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      children: [
        Stack(
          children: [
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: coverHeight,
              child: ShimmerLoading(
                child: ColoredBox(color: context.color.surfaceContainerHigh),
              ),
            ),
            Positioned(
              top: top + AppSize.spaceMd,
              left: tripPageGutter,
              child: const DetailBackButton(),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(
                tripPageGutter,
                coverHeight - 44.h,
                tripPageGutter,
                0,
              ),
              child: ShimmerCard(height: 210.h),
            ),
          ],
        ),
        Padding(
          padding: EdgeInsets.all(tripPageGutter),
          child: Column(
            children: [
              ShimmerCard(height: 96.h),
              SizedBox(height: AppSize.spaceMd),
              ShimmerCard(height: 180.h),
            ],
          ),
        ),
      ],
    );
  }
}
