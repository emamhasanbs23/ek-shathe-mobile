import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:ek_shathe_mobile/core/widgets/curved_app_bar.dart';
import 'package:ek_shathe_mobile/core/widgets/member_avatar.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/riverpod/auth_providers.dart';
import 'package:ek_shathe_mobile/features/expenses/data/models/expense_dto.dart';
import 'package:ek_shathe_mobile/features/expenses/presentation/expense_visual.dart';
import 'package:ek_shathe_mobile/features/expenses/presentation/money_format.dart';
import 'package:ek_shathe_mobile/features/expenses/presentation/riverpod/expense_providers.dart';
import 'package:ek_shathe_mobile/features/settlements/presentation/riverpod/settlement_providers.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/riverpod/trip_providers.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/user_display_name.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

class ExpenseDetailPage extends ConsumerStatefulWidget {
  const ExpenseDetailPage({
    super.key,
    required this.tripId,
    required this.expenseId,
  });

  final int tripId;
  final int expenseId;

  @override
  ConsumerState<ExpenseDetailPage> createState() => _ExpenseDetailPageState();
}

class _ExpenseDetailPageState extends ConsumerState<ExpenseDetailPage> {
  void _showMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _delete() async {
    final language = context.language;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: Icon(
          Icons.delete_outline_rounded,
          color: dialogContext.color.error,
          size: 32.sp,
        ),
        title: Text(language.expensesDeleteTitle),
        content: Text(language.expensesDeleteMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(language.commonCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: FilledButton.styleFrom(
              backgroundColor: dialogContext.color.error,
              foregroundColor: dialogContext.color.onError,
            ),
            child: Text(language.expensesDeleteConfirm),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    final ok = await ref
        .read(expenseActionControllerProvider.notifier)
        .delete(tripId: widget.tripId, expenseId: widget.expenseId);
    if (!mounted) return;
    if (ok) {
      context.pop();
    } else {
      final err = ref.read(expenseActionControllerProvider).error;
      _showMessage(err is Failure ? err.message : language.errorUnexpected);
    }
  }

  @override
  Widget build(BuildContext context) {
    final expenseAsync = ref.watch(
      expenseDetailProvider(widget.tripId, widget.expenseId),
    );
    final detailAsync = ref.watch(tripDetailProvider(widget.tripId));
    final settlementAsync = ref.watch(tripSettlementProvider(widget.tripId));
    final userAsync = ref.watch(currentUserProvider);
    final busy = ref.watch(expenseActionControllerProvider).isLoading;
    final locked = settlementAsync.value != null;
    final userId = int.tryParse(userAsync.value?.id ?? '');
    final organizerId = detailAsync.value?.trip.organizerId;
    final memberInfo = memberInfoMap(detailAsync.value?.members ?? const []);
    final expense = expenseAsync.value;
    final canMutate =
        !locked &&
        expense != null &&
        userId != null &&
        (userId == expense.createdBy || userId == organizerId);
    final language = context.language;
    final colors = context.color;

    return CurvedAppBarScaffold(
      title: language.expensesDetailTitle,
      showBackButton: true,
      actions: [
        if (canMutate)
          CurvedAppBarIconButton(
            icon: Icons.delete_outline_rounded,
            onPressed: busy ? () {} : _delete,
          ),
      ],
      body: expenseAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) =>
            Center(child: Text(error is Failure ? error.message : '$error')),
        data: (expense) {
          return RefreshIndicator(
            onRefresh: () async {
              ref.invalidate(
                expenseDetailProvider(widget.tripId, widget.expenseId),
              );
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
                _ExpenseHero(
                  expense: expense,
                  payer: infoForUser(expense.paidBy, memberInfo),
                ),
                if (locked) ...[
                  SizedBox(height: AppSize.spaceMd),
                  _InfoBanner(
                    icon: Icons.lock_rounded,
                    message: language.expensesLedgerLocked,
                    background: colors.infoContainer,
                    foreground: colors.onInfoContainer,
                  ),
                ],
                SizedBox(height: AppSize.space2xl),
                _SectionHeader(
                  title: language.expensesSharesTitle,
                  subtitle: language.expensesSplitBetween(
                    expense.participants.length,
                  ),
                ),
                SizedBox(height: AppSize.spaceMd),
                _Card(
                  child: Column(
                    children: [
                      for (final (i, p) in expense.participants.indexed) ...[
                        if (i > 0)
                          Divider(
                            height: AppSize.space2xl,
                            color: colors.outlineVariant.withValues(alpha: 0.5),
                          ),
                        _ShareRow(
                          info: infoForUser(p.userId, memberInfo),
                          isPayer: p.userId == expense.paidBy,
                          isMe: p.userId == userId,
                          share: p.shareAmount,
                        ),
                      ],
                    ],
                  ),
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
// Hero
// ─────────────────────────────────────────────────────────────────────────────

class _ExpenseHero extends StatelessWidget {
  const _ExpenseHero({required this.expense, required this.payer});

  final ExpenseDto expense;
  final MemberDisplayInfo payer;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;
    final language = context.language;
    final visual = expenseVisualFor(expense);
    final created = expense.createdAt;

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
                width: 52.sp,
                height: 52.sp,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(AppSize.radiusLg),
                ),
                child: Icon(visual.icon, color: visual.color, size: 26.sp),
              ),
              SizedBox(width: AppSize.spaceMd),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      expense.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: textStyles.titleLarge.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    if (created != null)
                      Text(
                        DateFormat.yMMMd().add_jm().format(created.toLocal()),
                        style: textStyles.labelMedium.copyWith(
                          color: Colors.white.withValues(alpha: 0.75),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: AppSize.space2xl),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              poishaToBdtDisplay(expense.amount),
              style: textStyles.displaySmall.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.5,
              ),
            ),
          ),
          SizedBox(height: AppSize.spaceLg),
          Container(
            padding: EdgeInsets.fromLTRB(
              AppSize.spaceXs,
              AppSize.spaceXs,
              AppSize.spaceMd,
              AppSize.spaceXs,
            ),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(100),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                MemberAvatar(
                  name: payer.name,
                  imageUrl: payer.avatarUrl,
                  size: 28,
                ),
                SizedBox(width: AppSize.spaceSm),
                Flexible(
                  child: Text(
                    language.expensesPaidBy(payer.name),
                    overflow: TextOverflow.ellipsis,
                    style: textStyles.labelLarge.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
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
// Shares
// ─────────────────────────────────────────────────────────────────────────────

class _ShareRow extends StatelessWidget {
  const _ShareRow({
    required this.info,
    required this.isPayer,
    required this.isMe,
    required this.share,
  });

  final MemberDisplayInfo info;
  final bool isPayer;
  final bool isMe;
  final String share;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;
    final language = context.language;

    Widget tag(String text, Color bg, Color fg) => Container(
      margin: EdgeInsets.only(left: AppSize.spaceXs),
      padding: EdgeInsets.symmetric(
        horizontal: AppSize.spaceSm,
        vertical: AppSize.spaceXxs,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Text(
        text,
        style: textStyles.labelSmall.copyWith(
          color: fg,
          fontWeight: FontWeight.w700,
        ),
      ),
    );

    return Row(
      children: [
        MemberAvatar(name: info.name, imageUrl: info.avatarUrl, size: 40),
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
              if (isMe)
                tag(
                  language.settlementsYouTag,
                  colors.primaryContainer,
                  colors.onPrimaryContainer,
                ),
              if (isPayer)
                tag(
                  language.expensesPayerTag,
                  colors.successContainer,
                  colors.onSuccessContainer,
                ),
            ],
          ),
        ),
        SizedBox(width: AppSize.spaceSm),
        Text(
          poishaToBdtDisplay(share),
          style: textStyles.titleSmall.copyWith(
            fontWeight: FontWeight.w700,
            color: colors.textPrimary,
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Shared bits
// ─────────────────────────────────────────────────────────────────────────────

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, this.subtitle});

  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: textStyles.titleMedium.copyWith(
                  fontWeight: FontWeight.w700,
                  color: colors.textPrimary,
                ),
              ),
              if (subtitle != null)
                Text(
                  subtitle!,
                  style: textStyles.labelMedium.copyWith(
                    color: colors.textSecondary,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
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
      child: child,
    );
  }
}

class _InfoBanner extends StatelessWidget {
  const _InfoBanner({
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
      padding: EdgeInsets.all(AppSize.spaceMd),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppSize.radiusLg),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18.sp, color: foreground),
          SizedBox(width: AppSize.spaceSm),
          Expanded(
            child: Text(
              message,
              style: context.textStyle.bodySmall.copyWith(
                color: foreground,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
