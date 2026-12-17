import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/router/app_routes.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:ek_shathe_mobile/core/widgets/error_state.dart';
import 'package:ek_shathe_mobile/core/widgets/member_avatar.dart';
import 'package:ek_shathe_mobile/core/widgets/shimmer_loading.dart';
import 'package:ek_shathe_mobile/core/widgets/status_chip.dart';
import 'package:ek_shathe_mobile/features/settlements/presentation/riverpod/settlement_providers.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/join_request_dto.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/trip_dto.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/trip_member_dto.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/riverpod/trip_providers.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/user_display_name.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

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
    final ok = await action();
    if (!mounted) return;
    if (ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.language.tripsActionSuccess)),
      );
      return;
    }
    final err = ref.read(tripActionControllerProvider).error;
    final message = err is Failure
        ? err.toMessage(context)
        : context.language.errorUnexpected;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final detailAsync = ref.watch(tripDetailProvider(widget.tripId));
    final actionBusy = ref.watch(tripActionControllerProvider).isLoading ||
        ref.watch(settlementActionControllerProvider).isLoading;

    return Scaffold(
      body: detailAsync.when(
        loading: () => const _TripDetailSkeleton(),
        error: (error, _) => ErrorState(
          title: context.language.errorTitle,
          message: error is Failure
              ? error.toMessage(context)
              : context.language.errorUnexpected,
          onRetry: () => ref.invalidate(tripDetailProvider(widget.tripId)),
        ),
        data: (detail) => _TripDetailContent(
          detail: detail,
          tripId: widget.tripId,
          actionBusy: actionBusy,
          joinMessageController: _joinMessageController,
          onRunAction: _runAction,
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
    final settlement = ref.watch(tripSettlementProvider(tripId)).value;
    final allConfirmed = settlement != null &&
        (settlement.settlements.isEmpty ||
            settlement.settlements.every(
              (s) => s.payment?.status == 'CONFIRMED',
            ));

    return RefreshIndicator(
      onRefresh: () async => ref.invalidate(tripDetailProvider(tripId)),
      child: CustomScrollView(
        slivers: [
          // Hero Header
          _TripHeroHeader(trip: trip),

          // Content
          SliverPadding(
            padding: EdgeInsets.all(AppSize.spaceLg),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // Status Banner (for SETTLING/COMPLETED)
                if (trip.status == 'SETTLING' || trip.status == 'COMPLETED')
                  _StatusBanner(
                    trip: trip,
                    allConfirmed: allConfirmed,
                  ),

                // Quick Info Cards
                _QuickInfoSection(trip: trip),

                SizedBox(height: AppSize.spaceLg),

                // Description (if available)
                if (trip.description != null &&
                    trip.description!.trim().isNotEmpty) ...[
                  _DescriptionCard(description: trip.description!),
                  SizedBox(height: AppSize.spaceLg),
                ],

                // Action Buttons for members
                if ((detail.role == TripViewerRole.organizer ||
                        detail.role == TripViewerRole.member) &&
                    (trip.status == 'STARTED' ||
                        trip.status == 'SETTLING' ||
                        trip.status == 'COMPLETED')) ...[
                  _ActionButtonsSection(tripId: tripId),
                  SizedBox(height: AppSize.spaceLg),
                ],

                // Organizer Actions
                if (detail.role == TripViewerRole.organizer) ...[
                  _OrganizerActionsSection(
                    trip: trip,
                    tripId: tripId,
                    actionBusy: actionBusy,
                    allConfirmed: allConfirmed,
                    onRunAction: onRunAction,
                  ),
                ],

                // Members Section
                _MembersSection(members: detail.members),

                // Join Request Section (for non-members)
                if (detail.role == TripViewerRole.nonMember) ...[
                  SizedBox(height: AppSize.spaceLg),
                  _JoinRequestSection(
                    trip: trip,
                    tripId: tripId,
                    actionBusy: actionBusy,
                    controller: joinMessageController,
                    onRunAction: onRunAction,
                  ),
                ],

                // Pending Requests (for organizer)
                if (detail.role == TripViewerRole.organizer &&
                    trip.status == 'OPEN') ...[
                  SizedBox(height: AppSize.spaceLg),
                  _PendingRequestsSection(
                    requests: detail.pendingRequests,
                    tripId: tripId,
                    actionBusy: actionBusy,
                    onRunAction: onRunAction,
                  ),
                ],

                // Bottom padding
                SizedBox(height: AppSize.space3xl),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Hero Header
// ─────────────────────────────────────────────────────────────────────────────

class _TripHeroHeader extends StatelessWidget {
  const _TripHeroHeader({required this.trip});

  final TripDto trip;

  static const _backgroundImageUrl =
      'https://miro.medium.com/v2/1*bZ-wbouQDCxKoLKRkGLcBQ.jpeg';

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;

    final title = (trip.title?.trim().isNotEmpty ?? false)
        ? trip.title!.trim()
        : trip.destination;

    return SliverAppBar(
      expandedHeight: 200.h,
      pinned: true,
      stretch: true,
      backgroundColor: colors.primary,
      foregroundColor: Colors.white,
      flexibleSpace: LayoutBuilder(
        builder: (context, constraints) {
          // Calculate collapse progress (0 = expanded, 1 = collapsed)
          final expandedHeight = 200.h;
          final collapsedHeight = kToolbarHeight + MediaQuery.of(context).padding.top;
          final currentHeight = constraints.maxHeight;
          final collapseProgress = 1 - ((currentHeight - collapsedHeight) / (expandedHeight - collapsedHeight)).clamp(0.0, 1.0);

          return FlexibleSpaceBar(
            titlePadding: EdgeInsets.only(
              left: collapseProgress > 0.5 ? 56.w : AppSize.spaceLg,
              right: AppSize.spaceLg,
              bottom: 14.h,
            ),
            title: Text(
              title,
              style: textStyles.titleMedium.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                shadows: [
                  Shadow(
                    color: Colors.black.withValues(alpha: 0.5),
                    blurRadius: 4,
                  ),
                ],
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            background: Stack(
              fit: StackFit.expand,
              children: [
                // Background image
                Image.network(
                  _backgroundImageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          colors.primary,
                          colors.primaryContainer,
                        ],
                      ),
                    ),
                  ),
                ),
                // Dark gradient overlay for text visibility
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withValues(alpha: 0.2),
                        Colors.black.withValues(alpha: 0.4),
                        Colors.black.withValues(alpha: 0.6),
                      ],
                      stops: const [0.0, 0.5, 1.0],
                    ),
                  ),
                ),
                // Content - positioned at bottom
                Positioned(
                  left: AppSize.spaceLg,
                  right: AppSize.spaceLg,
                  bottom: 50.h,
                  child: StatusChip.fromString(trip.status),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Status Banner
// ─────────────────────────────────────────────────────────────────────────────

class _StatusBanner extends StatelessWidget {
  const _StatusBanner({
    required this.trip,
    required this.allConfirmed,
  });

  final TripDto trip;
  final bool allConfirmed;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;
    final language = context.language;

    final isCompleted = trip.status == 'COMPLETED';
    final bannerColor = isCompleted
        ? colors.surfaceContainerHigh
        : (allConfirmed ? colors.successContainer : colors.warningContainer);
    final textColor = isCompleted
        ? colors.textSecondary
        : (allConfirmed ? colors.onSuccessContainer : colors.onWarningContainer);
    final icon = isCompleted
        ? Icons.check_circle_outline
        : (allConfirmed ? Icons.verified_outlined : Icons.payments_outlined);
    final message = isCompleted
        ? language.tripsCompletedBanner
        : (allConfirmed
            ? language.tripsAllSettledBanner
            : language.tripsSettlingBanner);

    return Container(
      margin: EdgeInsets.only(bottom: AppSize.spaceLg),
      padding: EdgeInsets.all(AppSize.spaceMd),
      decoration: BoxDecoration(
        color: bannerColor,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        children: [
          Icon(icon, color: textColor, size: 24.sp),
          SizedBox(width: AppSize.spaceMd),
          Expanded(
            child: Text(
              message,
              style: textStyles.bodyMedium.copyWith(
                color: textColor,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Quick Info Section
// ─────────────────────────────────────────────────────────────────────────────

class _QuickInfoSection extends StatelessWidget {
  const _QuickInfoSection({required this.trip});

  final TripDto trip;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;

    return Row(
      children: [
        Expanded(
          child: _InfoCard(
            icon: Icons.groups_outlined,
            label: 'Members',
            value: '${trip.memberCount}/${trip.capacity}',
            color: colors.primary,
          ),
        ),
        SizedBox(width: AppSize.spaceMd),
        Expanded(
          child: _InfoCard(
            icon: Icons.event_seat_outlined,
            label: 'Seats Left',
            value: '${trip.seatsLeft}',
            color: trip.seatsLeft > 0 ? colors.success : colors.error,
          ),
        ),
        SizedBox(width: AppSize.spaceMd),
        Expanded(
          child: _InfoCard(
            icon: Icons.timelapse_outlined,
            label: 'Duration',
            value: _calculateDuration(trip.startDate, trip.endDate),
            color: colors.tertiary,
          ),
        ),
      ],
    );
  }

  String _calculateDuration(DateTime start, DateTime end) {
    final days = end.difference(start).inDays + 1;
    return days == 1 ? '1 day' : '$days days';
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;

    return Card(
      child: Padding(
        padding: EdgeInsets.all(AppSize.spaceMd),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(8.sp),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 20.sp),
            ),
            SizedBox(height: AppSize.spaceSm),
            Text(
              value,
              style: textStyles.titleMedium.copyWith(
                color: colors.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 2.h),
            Text(
              label,
              style: textStyles.labelSmall.copyWith(
                color: colors.textTertiary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Description Card
// ─────────────────────────────────────────────────────────────────────────────

class _DescriptionCard extends StatelessWidget {
  const _DescriptionCard({required this.description});

  final String description;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;

    return Card(
      child: Padding(
        padding: EdgeInsets.all(AppSize.spaceLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.info_outline,
                  color: colors.icon,
                  size: 20.sp,
                ),
                SizedBox(width: AppSize.spaceSm),
                Text(
                  'About this trip',
                  style: textStyles.titleSmall.copyWith(
                    color: colors.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            SizedBox(height: AppSize.spaceMd),
            Text(
              description,
              style: textStyles.bodyMedium.copyWith(
                color: colors.textSecondary,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Action Buttons Section
// ─────────────────────────────────────────────────────────────────────────────

class _ActionButtonsSection extends StatelessWidget {
  const _ActionButtonsSection({required this.tripId});

  final int tripId;

  @override
  Widget build(BuildContext context) {
    final language = context.language;

    return Row(
      children: [
        Expanded(
          child: FilledButton.icon(
            onPressed: () => context.push(
              AppRoutePaths.tripExpensesPath(tripId),
            ),
            icon: const Icon(Icons.receipt_long_outlined),
            label: Text(language.tripsExpensesAction),
          ),
        ),
        SizedBox(width: AppSize.spaceMd),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () => context.push(
              AppRoutePaths.tripBalancesPath(tripId),
            ),
            icon: const Icon(Icons.account_balance_wallet_outlined),
            label: Text(language.tripsBalancesAction),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Organizer Actions Section
// ─────────────────────────────────────────────────────────────────────────────

class _OrganizerActionsSection extends ConsumerWidget {
  const _OrganizerActionsSection({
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

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.color;
    final language = context.language;

    if (trip.status == 'STARTED') {
      return Padding(
        padding: EdgeInsets.only(bottom: AppSize.spaceLg),
        child: FilledButton.icon(
          onPressed: actionBusy
              ? null
              : () async {
                  final result = await ref
                      .read(settlementActionControllerProvider.notifier)
                      .generate(tripId);
                  if (!context.mounted) return;
                  final messenger = ScaffoldMessenger.of(context);
                  if (result == null) {
                    final err =
                        ref.read(settlementActionControllerProvider).error;
                    messenger.showSnackBar(
                      SnackBar(
                        content: Text(
                          err is Failure
                              ? err.toMessage(context)
                              : language.errorUnexpected,
                        ),
                      ),
                    );
                  } else {
                    messenger.showSnackBar(
                      SnackBar(
                        content: Text(language.settlementsGenerated),
                      ),
                    );
                    ref.invalidate(tripDetailProvider(tripId));
                  }
                },
          icon: const Icon(Icons.payments_outlined),
          label: Text(language.tripsEndAndSettle),
          style: FilledButton.styleFrom(
            backgroundColor: colors.tertiary,
            foregroundColor: colors.onTertiary,
          ),
        ),
      );
    }

    if (trip.status == 'SETTLING') {
      return Padding(
        padding: EdgeInsets.only(bottom: AppSize.spaceLg),
        child: FilledButton.icon(
          onPressed: actionBusy || !allConfirmed
              ? null
              : () => onRunAction(
                    () => ref
                        .read(tripActionControllerProvider.notifier)
                        .completeTrip(tripId: tripId),
                  ),
          icon: const Icon(Icons.check_circle_outline),
          label: Text(language.tripsCompleteTrip),
          style: FilledButton.styleFrom(
            backgroundColor: colors.success,
            foregroundColor: Colors.white,
          ),
        ),
      );
    }

    return const SizedBox.shrink();
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Members Section
// ─────────────────────────────────────────────────────────────────────────────

class _MembersSection extends StatelessWidget {
  const _MembersSection({required this.members});

  final List<TripMemberDto> members;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;
    final language = context.language;

    return Card(
      child: Padding(
        padding: EdgeInsets.all(AppSize.spaceLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.groups_outlined,
                  color: colors.icon,
                  size: 20.sp,
                ),
                SizedBox(width: AppSize.spaceSm),
                Text(
                  language.tripsMembersTitle,
                  style: textStyles.titleSmall.copyWith(
                    color: colors.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 8.w,
                    vertical: 4.h,
                  ),
                  decoration: BoxDecoration(
                    color: colors.primaryContainer,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Text(
                    '${members.length}',
                    style: textStyles.labelMedium.copyWith(
                      color: colors.onPrimaryContainer,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: AppSize.spaceMd),
            ...members.map((member) => _MemberTile(member: member)),
          ],
        ),
      ),
    );
  }
}

class _MemberTile extends StatelessWidget {
  const _MemberTile({required this.member});

  final TripMemberDto member;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;
    final isOrganizer = member.role == 'ORGANIZER';

    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppSize.spaceSm),
      child: Row(
        children: [
          MemberAvatar(
            name: userDisplayName(member.userId, userName: member.userName),
            size: 40.sp,
          ),
          SizedBox(width: AppSize.spaceMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  userDisplayName(member.userId, userName: member.userName),
                  style: textStyles.bodyMedium.copyWith(
                    color: colors.textPrimary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  member.role.toLowerCase(),
                  style: textStyles.labelSmall.copyWith(
                    color: colors.textTertiary,
                  ),
                ),
              ],
            ),
          ),
          if (isOrganizer)
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: 8.w,
                vertical: 4.h,
              ),
              decoration: BoxDecoration(
                color: colors.secondaryContainer,
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.star,
                    color: colors.onSecondaryContainer,
                    size: 14.sp,
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    'Host',
                    style: textStyles.labelSmall.copyWith(
                      color: colors.onSecondaryContainer,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Join Request Section
// ─────────────────────────────────────────────────────────────────────────────

class _JoinRequestSection extends ConsumerWidget {
  const _JoinRequestSection({
    required this.trip,
    required this.tripId,
    required this.actionBusy,
    required this.controller,
    required this.onRunAction,
  });

  final TripDto trip;
  final int tripId;
  final bool actionBusy;
  final TextEditingController controller;
  final Future<void> Function(Future<bool> Function()) onRunAction;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.color;
    final textStyles = context.textStyle;
    final language = context.language;

    if (trip.status != 'OPEN' || trip.seatsLeft <= 0) {
      return Card(
        color: colors.surfaceContainerHigh,
        child: Padding(
          padding: EdgeInsets.all(AppSize.spaceLg),
          child: Row(
            children: [
              Icon(
                Icons.info_outline,
                color: colors.textSecondary,
                size: 24.sp,
              ),
              SizedBox(width: AppSize.spaceMd),
              Expanded(
                child: Text(
                  trip.status != 'OPEN'
                      ? language.tripsJoinNotOpen
                      : language.tripsJoinFull,
                  style: textStyles.bodyMedium.copyWith(
                    color: colors.textSecondary,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Card(
      child: Padding(
        padding: EdgeInsets.all(AppSize.spaceLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.waving_hand_outlined,
                  color: colors.primary,
                  size: 24.sp,
                ),
                SizedBox(width: AppSize.spaceSm),
                Text(
                  'Want to join?',
                  style: textStyles.titleSmall.copyWith(
                    color: colors.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            SizedBox(height: AppSize.spaceMd),
            TextField(
              controller: controller,
              decoration: InputDecoration(
                labelText: language.tripsJoinMessageLabel,
                hintText: 'Say hello to the organizer...',
              ),
              maxLines: 2,
            ),
            SizedBox(height: AppSize.spaceMd),
            FilledButton.icon(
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
              icon: const Icon(Icons.person_add_outlined),
              label: Text(language.tripsRequestJoin),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Pending Requests Section
// ─────────────────────────────────────────────────────────────────────────────

class _PendingRequestsSection extends ConsumerWidget {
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
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.color;
    final textStyles = context.textStyle;
    final language = context.language;

    return Card(
      child: Padding(
        padding: EdgeInsets.all(AppSize.spaceLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.pending_actions_outlined,
                  color: colors.icon,
                  size: 20.sp,
                ),
                SizedBox(width: AppSize.spaceSm),
                Text(
                  language.tripsPendingRequestsTitle,
                  style: textStyles.titleSmall.copyWith(
                    color: colors.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                if (requests.isNotEmpty)
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.w,
                      vertical: 4.h,
                    ),
                    decoration: BoxDecoration(
                      color: colors.warningContainer,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Text(
                      '${requests.length}',
                      style: textStyles.labelMedium.copyWith(
                        color: colors.onWarningContainer,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
              ],
            ),
            SizedBox(height: AppSize.spaceMd),
            if (requests.isEmpty)
              Padding(
                padding: EdgeInsets.symmetric(vertical: AppSize.spaceSm),
                child: Text(
                  language.tripsNoPendingRequests,
                  style: textStyles.bodyMedium.copyWith(
                    color: colors.textSecondary,
                  ),
                ),
              )
            else
              ...requests.map(
                (request) => _PendingRequestTile(
                  request: request,
                  tripId: tripId,
                  actionBusy: actionBusy,
                  onRunAction: onRunAction,
                ),
              ),
            SizedBox(height: AppSize.spaceLg),
            Divider(color: colors.outlineVariant),
            SizedBox(height: AppSize.spaceLg),

            // Organizer actions for OPEN trips
            _OrganizerOpenTripActions(
              tripId: tripId,
              memberCount: 0, // Will be overridden by parent
              actionBusy: actionBusy,
              onRunAction: onRunAction,
            ),
          ],
        ),
      ),
    );
  }
}

class _PendingRequestTile extends ConsumerWidget {
  const _PendingRequestTile({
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

    return Container(
      margin: EdgeInsets.symmetric(vertical: AppSize.spaceSm),
      padding: EdgeInsets.all(AppSize.spaceMd),
      decoration: BoxDecoration(
        color: colors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              MemberAvatar(
                name: userDisplayName(request.userId, userName: request.userName),
                size: 36.sp,
              ),
              SizedBox(width: AppSize.spaceMd),
              Expanded(
                child: Text(
                  userDisplayName(request.userId, userName: request.userName),
                  style: textStyles.bodyMedium.copyWith(
                    color: colors.textPrimary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          if (request.message != null &&
              request.message!.trim().isNotEmpty) ...[
            SizedBox(height: AppSize.spaceSm),
            Container(
              padding: EdgeInsets.all(AppSize.spaceSm),
              decoration: BoxDecoration(
                color: colors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.format_quote,
                    color: colors.textTertiary,
                    size: 16.sp,
                  ),
                  SizedBox(width: AppSize.spaceXs),
                  Expanded(
                    child: Text(
                      request.message!,
                      style: textStyles.bodySmall.copyWith(
                        color: colors.textSecondary,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          SizedBox(height: AppSize.spaceMd),
          Row(
            children: [
              Expanded(
                child: FilledButton(
                  onPressed: actionBusy
                      ? null
                      : () => onRunAction(
                            () => ref
                                .read(tripActionControllerProvider.notifier)
                                .accept(tripId: tripId, requestId: request.id),
                          ),
                  style: FilledButton.styleFrom(
                    backgroundColor: colors.success,
                    foregroundColor: Colors.white,
                  ),
                  child: Text(language.tripsAccept),
                ),
              ),
              SizedBox(width: AppSize.spaceSm),
              Expanded(
                child: OutlinedButton(
                  onPressed: actionBusy
                      ? null
                      : () => onRunAction(
                            () => ref
                                .read(tripActionControllerProvider.notifier)
                                .reject(tripId: tripId, requestId: request.id),
                          ),
                  child: Text(language.tripsReject),
                ),
              ),
            ],
          ),
        ],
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

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.color;
    final textStyles = context.textStyle;
    final language = context.language;

    // Get actual member count from trip detail
    final detail = ref.watch(tripDetailProvider(tripId)).value;
    final actualMemberCount = detail?.trip.memberCount ?? 0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FilledButton.icon(
          onPressed: actionBusy || actualMemberCount < 2
              ? null
              : () => onRunAction(
                    () => ref
                        .read(tripActionControllerProvider.notifier)
                        .updateStatus(tripId: tripId, status: 'STARTED'),
                  ),
          icon: const Icon(Icons.play_arrow_outlined),
          label: Text(language.tripsStartTrip),
        ),
        if (actualMemberCount < 2) ...[
          SizedBox(height: AppSize.spaceXs),
          Text(
            language.tripsStartNeedsMembers,
            style: textStyles.bodySmall.copyWith(
              color: colors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
        SizedBox(height: AppSize.spaceSm),
        OutlinedButton.icon(
          onPressed: actionBusy
              ? null
              : () => onRunAction(
                    () => ref
                        .read(tripActionControllerProvider.notifier)
                        .updateStatus(tripId: tripId, status: 'CANCELLED'),
                  ),
          icon: Icon(Icons.cancel_outlined, color: colors.error),
          label: Text(
            language.tripsCancelTrip,
            style: TextStyle(color: colors.error),
          ),
          style: OutlinedButton.styleFrom(
            side: BorderSide(color: colors.error),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Skeleton Loading
// ─────────────────────────────────────────────────────────────────────────────

class _TripDetailSkeleton extends StatelessWidget {
  const _TripDetailSkeleton();

  @override
  Widget build(BuildContext context) {
    final colors = context.color;

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          expandedHeight: 200.h,
          pinned: true,
          backgroundColor: colors.surfaceContainerHigh,
          flexibleSpace: FlexibleSpaceBar(
            background: ShimmerLoading(
              child: Container(
                color: colors.surfaceContainerHigh,
              ),
            ),
          ),
        ),
        SliverPadding(
          padding: EdgeInsets.all(AppSize.spaceLg),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              // Info cards skeleton
              Row(
                children: [
                  Expanded(child: ShimmerCard(height: 100.h)),
                  SizedBox(width: AppSize.spaceMd),
                  Expanded(child: ShimmerCard(height: 100.h)),
                  SizedBox(width: AppSize.spaceMd),
                  Expanded(child: ShimmerCard(height: 100.h)),
                ],
              ),
              SizedBox(height: AppSize.spaceLg),
              ShimmerCard(height: 120.h),
              SizedBox(height: AppSize.spaceLg),
              ShimmerCard(height: 200.h),
            ]),
          ),
        ),
      ],
    );
  }
}
