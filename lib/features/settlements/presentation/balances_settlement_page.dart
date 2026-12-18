import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:ek_shathe_mobile/core/widgets/curved_app_bar.dart';
import 'package:ek_shathe_mobile/core/widgets/member_avatar.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/riverpod/auth_providers.dart';
import 'package:ek_shathe_mobile/features/expenses/data/models/expense_dto.dart';
import 'package:ek_shathe_mobile/features/expenses/presentation/money_format.dart';
import 'package:ek_shathe_mobile/features/expenses/presentation/riverpod/expense_providers.dart';
import 'package:ek_shathe_mobile/features/settlements/data/models/settlement_dto.dart';
import 'package:ek_shathe_mobile/features/settlements/presentation/riverpod/settlement_providers.dart';
import 'package:ek_shathe_mobile/features/settlements/presentation/widgets/end_trip_confirm_dialog.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/riverpod/trip_providers.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/user_display_name.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

bool _allPaymentsConfirmed(SettlementSnapshotDto? snapshot) {
  if (snapshot == null) return false;
  if (snapshot.settlements.isEmpty) return true;
  return snapshot.settlements.every((s) => s.payment?.status == 'CONFIRMED');
}

BigInt _big(String value) => BigInt.tryParse(value) ?? BigInt.zero;

class BalancesSettlementPage extends ConsumerWidget {
  const BalancesSettlementPage({super.key, required this.tripId});

  final int tripId;

  Future<void> _endTripAndSettle(BuildContext context, WidgetRef ref) async {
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
            err is Failure ? err.message : context.language.errorUnexpected,
          ),
        ),
      );
    } else {
      messenger.showSnackBar(
        SnackBar(content: Text(context.language.settlementsGenerated)),
      );
    }
  }

  Future<void> _completeTrip(BuildContext context, WidgetRef ref) async {
    final ok = await ref
        .read(tripActionControllerProvider.notifier)
        .completeTrip(tripId: tripId);
    if (!context.mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    if (!ok) {
      final err = ref.read(tripActionControllerProvider).error;
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            err is Failure ? err.message : context.language.errorUnexpected,
          ),
        ),
      );
    } else {
      messenger.showSnackBar(
        SnackBar(content: Text(context.language.settlementsCompleted)),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final balancesAsync = ref.watch(tripBalancesProvider(tripId));
    final settlementAsync = ref.watch(tripSettlementProvider(tripId));
    final detailAsync = ref.watch(tripDetailProvider(tripId));
    final userAsync = ref.watch(currentUserProvider);
    final busy =
        ref.watch(settlementActionControllerProvider).isLoading ||
        ref.watch(tripActionControllerProvider).isLoading;
    final userId = int.tryParse(userAsync.value?.id ?? '');
    final trip = detailAsync.value?.trip;
    final isOrganizer = userId != null && userId == trip?.organizerId;
    final memberInfo = memberInfoMap(detailAsync.value?.members ?? const []);
    final snapshot = settlementAsync.value;
    final allConfirmed = _allPaymentsConfirmed(snapshot);
    final status = trip?.status;
    final colors = context.color;
    final language = context.language;

    return CurvedAppBarScaffold(
      title: language.settlementsTitle,
      showBackButton: true,
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(tripBalancesProvider(tripId));
          ref.invalidate(tripSettlementProvider(tripId));
          ref.invalidate(tripDetailProvider(tripId));
        },
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(
            AppSize.spaceLg,
            AppSize.spaceLg,
            AppSize.spaceLg,
            AppSize.space3xl,
          ),
          children: [
            if (status == 'SETTLING') ...[
              _StatusBanner(
                icon: allConfirmed
                    ? Icons.verified_rounded
                    : Icons.hourglass_top_rounded,
                message: allConfirmed
                    ? language.tripsAllSettledBanner
                    : language.tripsSettlingBanner,
                background: allConfirmed
                    ? colors.successContainer
                    : colors.warningContainer,
                foreground: allConfirmed
                    ? colors.onSuccessContainer
                    : colors.onWarningContainer,
              ),
              SizedBox(height: AppSize.spaceLg),
            ],
            if (status == 'COMPLETED') ...[
              _StatusBanner(
                icon: Icons.celebration_rounded,
                message: language.tripsCompletedBanner,
                background: colors.successContainer,
                foreground: colors.onSuccessContainer,
              ),
              SizedBox(height: AppSize.spaceLg),
            ],
            balancesAsync.when(
              loading: () => Padding(
                padding: EdgeInsets.all(AppSize.space2xl),
                child: const Center(child: CircularProgressIndicator()),
              ),
              error: (error, _) =>
                  Text(error is Failure ? error.message : '$error'),
              data: (balances) {
                if (balances.isEmpty) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _SectionTitle(title: language.settlementsBalancesTitle),
                      SizedBox(height: AppSize.spaceSm),
                      Text(
                        language.settlementsNoBalances,
                        style: context.textStyle.bodyMedium.copyWith(
                          color: colors.textSecondary,
                        ),
                      ),
                    ],
                  );
                }
                final mine = userId == null
                    ? null
                    : balances.where((b) => b.userId == userId).firstOrNull;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _BalanceSummaryCard(balances: balances, mine: mine),
                    SizedBox(height: AppSize.space2xl),
                    _SectionTitle(title: language.settlementsBalancesTitle),
                    SizedBox(height: AppSize.spaceMd),
                    for (final b in balances)
                      Padding(
                        padding: EdgeInsets.only(bottom: AppSize.spaceMd),
                        child: _BalanceTile(
                          balance: b,
                          info: infoForUser(b.userId, memberInfo),
                          isMe: b.userId == userId,
                        ),
                      ),
                  ],
                );
              },
            ),
            SizedBox(height: AppSize.spaceMd),
            if (snapshot == null) ...[
              if (isOrganizer && status == 'STARTED')
                _PrimaryActionButton(
                  icon: Icons.flag_rounded,
                  label: language.settlementsGenerate,
                  busy: busy,
                  onPressed: busy
                      ? null
                      : () => _endTripAndSettle(context, ref),
                )
              else if (status == 'STARTED')
                _StatusBanner(
                  icon: Icons.schedule_rounded,
                  message: language.settlementsWaitingOrganizer,
                  background: colors.surfaceContainer,
                  foreground: colors.textSecondary,
                ),
            ] else ...[
              SizedBox(height: AppSize.spaceSm),
              _SectionTitle(title: language.settlementsTransfersTitle),
              if (allConfirmed && status == 'SETTLING') ...[
                SizedBox(height: AppSize.spaceSm),
                Text(
                  language.settlementsAllConfirmed,
                  style: context.textStyle.bodyMedium.copyWith(
                    color: colors.textSecondary,
                  ),
                ),
              ],
              SizedBox(height: AppSize.spaceMd),
              ...snapshot.settlements.map(
                (s) => Padding(
                  padding: EdgeInsets.only(bottom: AppSize.spaceMd),
                  child: _TransferCard(
                    settlement: s,
                    fromInfo: infoForUser(s.fromUserId, memberInfo),
                    toInfo: infoForUser(s.toUserId, memberInfo),
                    userId: userId,
                    canAct: status == 'SETTLING',
                    busy: busy,
                    onMarkPaid: () => ref
                        .read(settlementActionControllerProvider.notifier)
                        .markPaid(tripId: tripId, settlementId: s.id),
                    onConfirm: () => ref
                        .read(settlementActionControllerProvider.notifier)
                        .confirm(tripId: tripId, settlementId: s.id),
                  ),
                ),
              ),
              if (isOrganizer && status == 'SETTLING') ...[
                SizedBox(height: AppSize.spaceSm),
                _PrimaryActionButton(
                  icon: Icons.check_circle_rounded,
                  label: language.settlementsCompleteTrip,
                  busy: busy,
                  background: colors.success,
                  onPressed: busy || !allConfirmed
                      ? null
                      : () => _completeTrip(context, ref),
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Summary hero
// ─────────────────────────────────────────────────────────────────────────────

class _BalanceSummaryCard extends StatelessWidget {
  const _BalanceSummaryCard({required this.balances, required this.mine});

  final List<BalanceDto> balances;
  final BalanceDto? mine;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;
    final language = context.language;

    final total = balances.fold<BigInt>(
      BigInt.zero,
      (sum, b) => sum + _big(b.totalPaid),
    );

    final myNet = mine == null ? null : _big(mine!.net);
    final position = switch (myNet) {
      null => null,
      final n when n > BigInt.zero => (
        Icons.south_west_rounded,
        language.settlementsYouGetBack(
          poishaToBdtDisplay(n.toString(), absolute: true),
        ),
        const Color(0xFF7CF0B0),
      ),
      final n when n < BigInt.zero => (
        Icons.north_east_rounded,
        language.settlementsYouOwe(
          poishaToBdtDisplay(n.toString(), absolute: true),
        ),
        const Color(0xFFFFB4A8),
      ),
      _ => (
        Icons.handshake_rounded,
        language.settlementsAllSquare,
        Colors.white,
      ),
    };

    return Container(
      padding: EdgeInsets.all(AppSize.space2xl),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSize.radiusXl),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            colors.primary,
            Color.lerp(colors.primary, colors.tertiary, 0.55)!,
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: colors.primary.withValues(alpha: 0.28),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(AppSize.spaceSm),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(AppSize.radiusLg),
                ),
                child: Icon(
                  Icons.pie_chart_rounded,
                  color: Colors.white,
                  size: 20.sp,
                ),
              ),
              SizedBox(width: AppSize.spaceMd),
              Text(
                language.settlementsTripTotal,
                style: textStyles.titleSmall.copyWith(
                  color: Colors.white.withValues(alpha: 0.85),
                ),
              ),
            ],
          ),
          SizedBox(height: AppSize.spaceLg),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              poishaToBdtDisplay(total.toString()),
              style: textStyles.displaySmall.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.5,
              ),
            ),
          ),
          if (position != null) ...[
            SizedBox(height: AppSize.spaceLg),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppSize.spaceMd,
                vertical: AppSize.spaceSm,
              ),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(100),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(position.$1, size: 16.sp, color: position.$3),
                  SizedBox(width: AppSize.spaceSm),
                  Text(
                    position.$2,
                    style: textStyles.labelLarge.copyWith(
                      color: position.$3,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Balance tile
// ─────────────────────────────────────────────────────────────────────────────

class _BalanceTile extends StatelessWidget {
  const _BalanceTile({
    required this.balance,
    required this.info,
    required this.isMe,
  });

  final BalanceDto balance;
  final MemberDisplayInfo info;
  final bool isMe;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;
    final language = context.language;

    final paid = _big(balance.totalPaid);
    final owed = _big(balance.totalOwed);
    final net = _big(balance.net);
    final positive = net > BigInt.zero;
    final negative = net < BigInt.zero;

    final accent = positive
        ? colors.success
        : negative
        ? colors.error
        : colors.textSecondary;
    final accentBg = positive
        ? colors.successContainer
        : negative
        ? colors.errorContainer
        : colors.surfaceContainer;
    final netLabel = positive
        ? language.settlementsGetsBack
        : negative
        ? language.settlementsOwes
        : language.settlementsSettled;

    // Share of what this member paid vs. their fair share, for the bar.
    final maxSide = paid > owed ? paid : owed;
    final paidRatio = maxSide == BigInt.zero
        ? 0.0
        : paid.toDouble() / maxSide.toDouble();

    return Container(
      padding: EdgeInsets.all(AppSize.spaceLg),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(AppSize.radiusXl),
        border: Border.all(
          color: isMe
              ? colors.primary.withValues(alpha: 0.35)
              : colors.outlineVariant.withValues(alpha: 0.6),
          width: isMe ? 1.5 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: colors.shadow.withValues(alpha: 0.05),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              MemberAvatar(name: info.name, imageUrl: info.avatarUrl, size: 44),
              SizedBox(width: AppSize.spaceMd),
              Expanded(
                child: Row(
                  children: [
                    Flexible(
                      child: Text(
                        info.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textStyles.titleMedium.copyWith(
                          fontWeight: FontWeight.w600,
                          color: colors.textPrimary,
                        ),
                      ),
                    ),
                    if (isMe) ...[
                      SizedBox(width: AppSize.spaceXs),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppSize.spaceSm,
                          vertical: AppSize.spaceXxs,
                        ),
                        decoration: BoxDecoration(
                          color: colors.primaryContainer,
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: Text(
                          language.settlementsYouTag,
                          style: textStyles.labelSmall.copyWith(
                            color: colors.onPrimaryContainer,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              SizedBox(width: AppSize.spaceSm),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSize.spaceSm,
                      vertical: AppSize.spaceXxs,
                    ),
                    decoration: BoxDecoration(
                      color: accentBg,
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Text(
                      netLabel,
                      style: textStyles.labelSmall.copyWith(
                        color: accent,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  SizedBox(height: AppSize.spaceXs),
                  Text(
                    poishaToBdtDisplay(balance.net, absolute: true),
                    style: textStyles.titleMedium.copyWith(
                      color: accent,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: AppSize.spaceMd),
          ClipRRect(
            borderRadius: BorderRadius.circular(100),
            child: LinearProgressIndicator(
              value: paidRatio,
              minHeight: 6.sp,
              backgroundColor: colors.surfaceContainerHigh,
              valueColor: AlwaysStoppedAnimation(accent.withValues(alpha: 0.8)),
            ),
          ),
          SizedBox(height: AppSize.spaceSm),
          Row(
            children: [
              _MiniStat(
                label: language.settlementsPaidLabel,
                value: poishaToBdtDisplay(balance.totalPaid),
              ),
              const Spacer(),
              _MiniStat(
                label: language.settlementsShareLabel,
                value: poishaToBdtDisplay(balance.totalOwed),
                alignEnd: true,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  const _MiniStat({
    required this.label,
    required this.value,
    this.alignEnd = false,
  });

  final String label;
  final String value;
  final bool alignEnd;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: '$label  ',
            style: textStyles.labelSmall.copyWith(color: colors.textTertiary),
          ),
          TextSpan(
            text: value,
            style: textStyles.labelMedium.copyWith(
              color: colors.textSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
      textAlign: alignEnd ? TextAlign.end : TextAlign.start,
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Transfer card
// ─────────────────────────────────────────────────────────────────────────────

class _TransferCard extends StatelessWidget {
  const _TransferCard({
    required this.settlement,
    required this.fromInfo,
    required this.toInfo,
    required this.userId,
    required this.canAct,
    required this.busy,
    required this.onMarkPaid,
    required this.onConfirm,
  });

  final SettlementDto settlement;
  final MemberDisplayInfo fromInfo;
  final MemberDisplayInfo toInfo;
  final int? userId;
  final bool canAct;
  final bool busy;
  final VoidCallback onMarkPaid;
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;
    final language = context.language;
    final payStatus = settlement.payment?.status ?? 'PENDING';
    final isPayer = userId == settlement.fromUserId;
    final isReceiver = userId == settlement.toUserId;

    final (
      Color fg,
      Color bg,
      IconData icon,
      String label,
    ) = switch (payStatus) {
      'CONFIRMED' => (
        colors.success,
        colors.successContainer,
        Icons.check_circle_rounded,
        language.settlementsStatusConfirmed,
      ),
      'MARKED_PAID' => (
        colors.warning,
        colors.warningContainer,
        Icons.schedule_rounded,
        language.settlementsStatusMarkedPaid,
      ),
      _ => (
        colors.textSecondary,
        colors.surfaceContainer,
        Icons.radio_button_unchecked_rounded,
        language.settlementsStatusPending,
      ),
    };

    Widget person(MemberDisplayInfo info) => Expanded(
      child: Column(
        children: [
          MemberAvatar(name: info.name, imageUrl: info.avatarUrl, size: 40),
          SizedBox(height: AppSize.spaceXs),
          Text(
            info.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: textStyles.labelMedium.copyWith(
              color: colors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );

    return Container(
      padding: EdgeInsets.all(AppSize.spaceLg),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(AppSize.radiusXl),
        border: Border.all(color: colors.outlineVariant.withValues(alpha: 0.6)),
        boxShadow: [
          BoxShadow(
            color: colors.shadow.withValues(alpha: 0.05),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              person(fromInfo),
              Column(
                children: [
                  Text(
                    poishaToBdtDisplay(settlement.amount),
                    style: textStyles.titleMedium.copyWith(
                      fontWeight: FontWeight.w800,
                      color: colors.textPrimary,
                    ),
                  ),
                  SizedBox(height: AppSize.spaceXxs),
                  Icon(
                    Icons.arrow_forward_rounded,
                    size: 20.sp,
                    color: colors.secondary,
                  ),
                ],
              ),
              person(toInfo),
            ],
          ),
          SizedBox(height: AppSize.spaceMd),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppSize.spaceMd,
              vertical: AppSize.spaceXs,
            ),
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(100),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 14.sp, color: fg),
                SizedBox(width: AppSize.spaceXs),
                Text(
                  label,
                  style: textStyles.labelSmall.copyWith(
                    color: fg,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          if (canAct && isPayer && payStatus == 'PENDING') ...[
            SizedBox(height: AppSize.spaceMd),
            _PrimaryActionButton(
              icon: Icons.payments_rounded,
              label: language.settlementsMarkPaid,
              busy: busy,
              compact: true,
              onPressed: busy ? null : onMarkPaid,
            ),
          ],
          if (canAct && isReceiver && payStatus == 'MARKED_PAID') ...[
            SizedBox(height: AppSize.spaceMd),
            _PrimaryActionButton(
              icon: Icons.done_all_rounded,
              label: language.settlementsConfirm,
              busy: busy,
              compact: true,
              background: colors.success,
              onPressed: busy ? null : onConfirm,
            ),
          ],
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Shared bits
// ─────────────────────────────────────────────────────────────────────────────

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: context.textStyle.titleMedium.copyWith(
        fontWeight: FontWeight.w700,
        color: context.color.textPrimary,
      ),
    );
  }
}

class _StatusBanner extends StatelessWidget {
  const _StatusBanner({
    required this.icon,
    required this.message,
    required this.background,
    required this.foreground,
  });

  final IconData icon;
  final String message;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSize.spaceLg,
        vertical: AppSize.spaceMd,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppSize.radiusLg),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20.sp, color: foreground),
          SizedBox(width: AppSize.spaceMd),
          Expanded(
            child: Text(
              message,
              style: context.textStyle.bodyMedium.copyWith(
                color: foreground,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PrimaryActionButton extends StatelessWidget {
  const _PrimaryActionButton({
    required this.icon,
    required this.label,
    required this.busy,
    required this.onPressed,
    this.background,
    this.compact = false,
  });

  final IconData icon;
  final String label;
  final bool busy;
  final VoidCallback? onPressed;
  final Color? background;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    return SizedBox(
      width: double.infinity,
      height: compact ? 44.sp : 56.sp,
      child: FilledButton.icon(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: background ?? colors.primary,
          foregroundColor: Colors.white,
          elevation: compact ? 0 : 3,
          shadowColor: (background ?? colors.primary).withValues(alpha: 0.4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              compact ? AppSize.radiusLg : AppSize.radiusXl,
            ),
          ),
        ),
        icon: busy
            ? SizedBox(
                width: 18.sp,
                height: 18.sp,
                child: const CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : Icon(icon, size: 20.sp),
        label: Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: compact ? 14.sp : 16.sp,
          ),
        ),
      ),
    );
  }
}
