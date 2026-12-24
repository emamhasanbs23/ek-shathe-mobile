import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/theme/app_palette.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/surface_roles.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:ek_shathe_mobile/core/widgets/app_button.dart';
import 'package:ek_shathe_mobile/core/widgets/member_avatar.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/riverpod/auth_providers.dart';
import 'package:ek_shathe_mobile/features/expenses/data/models/expense_dto.dart';
import 'package:ek_shathe_mobile/features/expenses/presentation/money_format.dart';
import 'package:ek_shathe_mobile/features/expenses/presentation/riverpod/expense_providers.dart';
import 'package:ek_shathe_mobile/features/settlements/data/models/settlement_dto.dart';
import 'package:ek_shathe_mobile/features/settlements/presentation/riverpod/settlement_providers.dart';
import 'package:ek_shathe_mobile/features/settlements/presentation/widgets/end_trip_confirm_dialog.dart';
import 'package:ek_shathe_mobile/features/settlements/presentation/widgets/mark_paid_sheet.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/riverpod/trip_providers.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/user_display_name.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/widgets/detail_kit.dart';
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

  Future<void> _markPaid(
    BuildContext context,
    WidgetRef ref,
    int settlementId,
  ) async {
    final result = await showMarkPaidSheet(context);
    if (result == null || !result.confirmed || !context.mounted) return;

    final ok = await ref
        .read(settlementActionControllerProvider.notifier)
        .markPaid(
          tripId: tripId,
          settlementId: settlementId,
          proofBytes: result.proof?.bytes,
          proofContentType: result.proof?.contentType,
        );
    if (!context.mounted || ok) return;
    final err = ref.read(settlementActionControllerProvider).error;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          err is Failure ? err.message : context.language.errorUnexpected,
        ),
      ),
    );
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

    return DetailPage(
      eyebrow: tripDisplayName(trip),
      title: language.settlementsTitle,
      onRefresh: () async {
        ref
          ..invalidate(tripBalancesProvider(tripId))
          ..invalidate(tripSettlementProvider(tripId))
          ..invalidate(tripDetailProvider(tripId));
      },
      children: [
        if (status == 'SETTLING') ...[
          DetailBanner(
            icon: allConfirmed
                ? Icons.verified_rounded
                : Icons.hourglass_top_rounded,
            message: allConfirmed
                ? language.tripsAllSettledBanner
                : language.tripsSettlingBanner,
            color: allConfirmed ? colors.success : colors.warning,
          ),
          SizedBox(height: AppSize.spaceMd),
        ],
        if (status == 'COMPLETED') ...[
          DetailBanner(
            icon: Icons.celebration_rounded,
            message: language.tripsCompletedBanner,
            color: colors.success,
          ),
          SizedBox(height: AppSize.spaceMd),
        ],
        ...balancesAsync.when(
          loading: () => [
            Padding(
              padding: EdgeInsets.only(top: AppSize.space3xl),
              child: const Center(child: CircularProgressIndicator()),
            ),
          ],
          error: (error, _) => [
            DetailBanner(
              icon: Icons.error_outline_rounded,
              message: error is Failure
                  ? error.message
                  : language.errorUnexpected,
              color: colors.error,
            ),
          ],
          data: (balances) {
            if (balances.isEmpty) {
              return [
                DetailSectionLabel(language.settlementsBalancesTitle),
                Text(
                  language.settlementsNoBalances,
                  style: context.textStyle.bodyMedium.copyWith(
                    color: colors.textSecondary,
                  ),
                ),
              ];
            }
            final mine = userId == null
                ? null
                : balances.where((b) => b.userId == userId).firstOrNull;
            return [
              _TripTotalCard(balances: balances, mine: mine),
              DetailSectionLabel(language.settlementsBalancesTitle),
              GroupCard(
                children: [
                  for (final b in balances)
                    _BalanceRow(
                      balance: b,
                      info: infoForUser(b.userId, memberInfo),
                      isMe: b.userId == userId,
                    ),
                ],
              ),
            ];
          },
        ),
        if (snapshot == null) ...[
          if (isOrganizer && status == 'STARTED') ...[
            SizedBox(height: AppSize.spaceLg),
            AppButton(
              label: language.settlementsGenerate,
              busy: busy,
              onPressed: busy ? null : () => _endTripAndSettle(context, ref),
            ),
          ] else if (status == 'STARTED') ...[
            SizedBox(height: AppSize.spaceLg),
            DetailBanner(
              icon: Icons.schedule_rounded,
              message: language.settlementsWaitingOrganizer,
              color: colors.textSecondary,
            ),
          ],
        ] else ...[
          DetailSectionLabel(language.settlementsTransfersTitle),
          if (allConfirmed && status == 'SETTLING')
            Padding(
              padding: EdgeInsets.only(bottom: AppSize.spaceSm),
              child: Text(
                language.settlementsAllConfirmed,
                style: context.textStyle.bodySmall.copyWith(
                  color: colors.textSecondary,
                ),
              ),
            ),
          if (snapshot.settlements.isNotEmpty)
            GroupCard(
              children: [
                for (final s in snapshot.settlements)
                  _TransferRow(
                    settlement: s,
                    fromInfo: infoForUser(s.fromUserId, memberInfo),
                    toInfo: infoForUser(s.toUserId, memberInfo),
                    userId: userId,
                    canAct: status == 'SETTLING',
                    busy: busy,
                    onMarkPaid: () => _markPaid(context, ref, s.id),
                    onConfirm: () => ref
                        .read(settlementActionControllerProvider.notifier)
                        .confirm(tripId: tripId, settlementId: s.id),
                  ),
              ],
            ),
          if (isOrganizer && status == 'SETTLING') ...[
            SizedBox(height: AppSize.spaceLg),
            AppButton(
              label: language.settlementsCompleteTrip,
              busy: busy,
              color: colors.success,
              onPressed: busy || !allConfirmed
                  ? null
                  : () => _completeTrip(context, ref),
            ),
          ],
        ],
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Trip total
// ─────────────────────────────────────────────────────────────────────────────

class _TripTotalCard extends StatelessWidget {
  const _TripTotalCard({required this.balances, required this.mine});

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
        language.settlementsYouGetBackLabel,
        poishaToBdtDisplay(n.toString(), absolute: true),
        colors.success,
      ),
      final n when n < BigInt.zero => (
        Icons.north_east_rounded,
        language.settlementsYouOweLabel,
        poishaToBdtDisplay(n.toString(), absolute: true),
        colors.error,
      ),
      _ => (
        Icons.handshake_rounded,
        language.settlementsAllSquare,
        null,
        colors.success,
      ),
    };

    return NavyCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          NavyLabel(language.settlementsTripTotal),
          SizedBox(height: AppSize.spaceXs),
          NavyAmount(poishaToBdtDisplay(total.toString())),
          if (position != null) ...[
            SizedBox(height: AppSize.spaceMd),
            Container(
              padding: EdgeInsets.all(AppSize.spaceSm),
              decoration: BoxDecoration(
                color: context.raisedSurface,
                borderRadius: BorderRadius.circular(AppSize.radius),
              ),
              child: Row(
                children: [
                  TintedIcon(
                    icon: position.$1,
                    color: AppPalette.accent,
                    size: 36.r,
                  ),
                  SizedBox(width: AppSize.spaceMd),
                  Expanded(
                    child: position.$3 == null
                        ? Text(
                            position.$2,
                            style: textStyles.titleSmall.copyWith(
                              color: position.$4,
                              fontWeight: FontWeight.w700,
                            ),
                          )
                        : Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: '${position.$2}  ',
                                  style: TextStyle(color: colors.textSecondary),
                                ),
                                TextSpan(
                                  text: position.$3,
                                  style: TextStyle(
                                    color: position.$4,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ],
                            ),
                            style: textStyles.titleSmall,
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
// Balance row
// ─────────────────────────────────────────────────────────────────────────────

class _BalanceRow extends StatelessWidget {
  const _BalanceRow({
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
    final netLabel = positive
        ? language.settlementsGetsBack
        : negative
        ? language.settlementsOwes
        : language.settlementsSettled;

    // What this member paid against their fair share.
    final maxSide = paid > owed ? paid : owed;
    final paidRatio = maxSide == BigInt.zero
        ? 0.0
        : paid.toDouble() / maxSide.toDouble();

    return Padding(
      padding: EdgeInsets.all(AppSize.spaceLg),
      child: Column(
        children: [
          Row(
            children: [
              MemberAvatar(name: info.name, imageUrl: info.avatarUrl, size: 36),
              SizedBox(width: AppSize.spaceMd),
              Expanded(
                child: Row(
                  children: [
                    Flexible(
                      child: Text(
                        info.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textStyles.titleSmall.copyWith(
                          fontWeight: FontWeight.w600,
                          color: colors.textPrimary,
                        ),
                      ),
                    ),
                    if (isMe) ...[
                      SizedBox(width: AppSize.spaceXs),
                      Flexible(
                        child: DetailPill(
                          label: language.settlementsYouTag,
                          color: context.brandAccent,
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
                  Text(
                    netLabel,
                    style: textStyles.labelSmall.copyWith(
                      color: accent,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (net != BigInt.zero)
                    Text(
                      poishaToBdtDisplay(balance.net, absolute: true),
                      style: textStyles.titleSmall.copyWith(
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
              minHeight: 5.h,
              backgroundColor: colors.outlineVariant.withValues(alpha: 0.35),
              valueColor: AlwaysStoppedAnimation(
                positive ? colors.success : context.brandAccent,
              ),
            ),
          ),
          SizedBox(height: AppSize.spaceSm),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: _MiniStat(
                  label: language.settlementsPaidLabel,
                  value: poishaToBdtDisplay(balance.totalPaid),
                ),
              ),
              SizedBox(width: AppSize.spaceSm),
              Flexible(
                child: _MiniStat(
                  label: language.settlementsShareLabel,
                  value: poishaToBdtDisplay(balance.totalOwed),
                  alignEnd: true,
                ),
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
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: '$label ',
            style: TextStyle(color: colors.textTertiary),
          ),
          TextSpan(
            text: value,
            style: TextStyle(
              color: colors.textSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      textAlign: alignEnd ? TextAlign.end : TextAlign.start,
      style: context.textStyle.labelSmall,
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Transfer row
// ─────────────────────────────────────────────────────────────────────────────

class _TransferRow extends StatelessWidget {
  const _TransferRow({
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
      Color statusColor,
      IconData statusIcon,
      String statusLabel,
    ) = switch (payStatus) {
      'CONFIRMED' => (
        colors.success,
        Icons.check_circle_rounded,
        language.settlementsStatusConfirmed,
      ),
      'MARKED_PAID' => (
        colors.warning,
        Icons.schedule_rounded,
        language.settlementsStatusMarkedPaid,
      ),
      _ => (
        colors.textSecondary,
        Icons.radio_button_unchecked_rounded,
        language.settlementsStatusPending,
      ),
    };

    String name(MemberDisplayInfo info, {required bool me}) =>
        me ? language.settlementsYouTag : info.name;

    return Padding(
      padding: EdgeInsets.all(AppSize.spaceLg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              SizedBox(
                width: 58.r,
                height: 36.r,
                child: Stack(
                  children: [
                    MemberAvatar(
                      name: fromInfo.name,
                      imageUrl: fromInfo.avatarUrl,
                      size: 36,
                    ),
                    Positioned(
                      left: 20.r,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: context.raisedSurface,
                            width: 2,
                          ),
                        ),
                        child: MemberAvatar(
                          name: toInfo.name,
                          imageUrl: toInfo.avatarUrl,
                          size: 32,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: AppSize.spaceSm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(text: name(fromInfo, me: isPayer)),
                          WidgetSpan(
                            alignment: PlaceholderAlignment.middle,
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: AppSize.spaceXs,
                              ),
                              child: Icon(
                                Icons.arrow_forward_rounded,
                                size: 14.sp,
                                color: AppPalette.accent,
                              ),
                            ),
                          ),
                          TextSpan(text: name(toInfo, me: isReceiver)),
                        ],
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textStyles.titleSmall.copyWith(
                        fontWeight: FontWeight.w600,
                        color: colors.textPrimary,
                      ),
                    ),
                    SizedBox(height: AppSize.spaceXs),
                    DetailPill(
                      label: statusLabel,
                      icon: statusIcon,
                      color: statusColor,
                    ),
                  ],
                ),
              ),
              SizedBox(width: AppSize.spaceSm),
              Text(
                poishaToBdtDisplay(settlement.amount),
                style: textStyles.titleSmall.copyWith(
                  fontWeight: FontWeight.w800,
                  color: colors.textPrimary,
                ),
              ),
            ],
          ),
          if (settlement.payment?.proofUrl != null &&
              settlement.payment!.proofUrl!.trim().isNotEmpty) ...[
            SizedBox(height: AppSize.spaceMd),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: () => showProofImage(
                  context,
                  settlement.payment!.proofUrl!.trim(),
                ),
                icon: const Icon(Icons.image_outlined),
                label: Text(language.settlementsProofView),
              ),
            ),
          ],
          if (canAct && isPayer && payStatus == 'PENDING') ...[
            SizedBox(height: AppSize.spaceMd),
            AppButton(
              compact: true,
              label: language.settlementsMarkPaid,
              busy: busy,
              onPressed: busy ? null : onMarkPaid,
            ),
          ],
          if (canAct && isReceiver && payStatus == 'MARKED_PAID') ...[
            SizedBox(height: AppSize.spaceMd),
            AppButton(
              compact: true,
              label: language.settlementsConfirm,
              busy: busy,
              color: colors.success,
              onPressed: busy ? null : onConfirm,
            ),
          ],
        ],
      ),
    );
  }
}
