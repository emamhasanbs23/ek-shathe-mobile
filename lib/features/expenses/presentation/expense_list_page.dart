import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/router/app_routes.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:ek_shathe_mobile/core/widgets/curved_app_bar.dart';
import 'package:ek_shathe_mobile/core/widgets/empty_state.dart';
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
import 'package:material_ui/material_ui.dart';

class ExpenseListPage extends ConsumerWidget {
  const ExpenseListPage({super.key, required this.tripId});

  final int tripId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final expensesAsync = ref.watch(tripExpensesProvider(tripId));
    final settlementAsync = ref.watch(tripSettlementProvider(tripId));
    final detailAsync = ref.watch(tripDetailProvider(tripId));
    final names = memberNameMap(detailAsync.value?.members ?? const []);
    final locked = settlementAsync.value != null;
    final language = context.language;

    void openCreate() =>
        context.push(AppRoutePaths.tripExpenseCreatePath(tripId));

    return CurvedAppBarScaffold(
      title: language.expensesTitle,
      showBackButton: true,
      floatingActionButton: locked
          ? null
          : FloatingActionButton.extended(
              onPressed: openCreate,
              backgroundColor: context.color.secondary,
              foregroundColor: context.color.onSecondary,
              icon: const Icon(Icons.add_rounded),
              label: Text(
                language.expensesCreateTitle,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
      body: expensesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(
          child: Padding(
            padding: EdgeInsets.all(AppSize.spaceLg),
            child: Text(
              error is Failure ? error.message : language.errorUnexpected,
              textAlign: TextAlign.center,
            ),
          ),
        ),
        data: (expenses) {
          return RefreshIndicator(
            onRefresh: () async {
              ref.invalidate(tripExpensesProvider(tripId));
              ref.invalidate(tripSettlementProvider(tripId));
            },
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.fromLTRB(
                AppSize.spaceLg,
                AppSize.spaceLg,
                AppSize.spaceLg,
                96.sp,
              ),
              children: [
                _ExpenseSummaryCard(expenses: expenses),
                if (locked) ...[
                  SizedBox(height: AppSize.spaceMd),
                  _LockedBanner(message: language.expensesLedgerLocked),
                ],
                SizedBox(height: AppSize.space2xl),
                if (expenses.isEmpty)
                  Padding(
                    padding: EdgeInsets.only(top: AppSize.space2xl),
                    child: EmptyState(
                      icon: Icons.receipt_long_rounded,
                      title: language.expensesEmpty,
                      subtitle: locked ? null : language.expensesEmptySubtitle,
                      compact: true,
                    ),
                  )
                else ...[
                  _SectionTitle(
                    title: language.expensesAllTitle,
                    trailing: language.expensesCount(expenses.length),
                  ),
                  SizedBox(height: AppSize.spaceMd),
                  for (final expense in expenses)
                    Padding(
                      padding: EdgeInsets.only(bottom: AppSize.spaceMd),
                      child: _ExpenseTile(
                        expense: expense,
                        payerName: nameForUser(expense.paidBy, names),
                        onTap: () => context.push(
                          AppRoutePaths.tripExpenseDetailPath(
                            tripId,
                            expense.id,
                          ),
                        ),
                      ),
                    ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Summary hero
// ─────────────────────────────────────────────────────────────────────────────

class _ExpenseSummaryCard extends StatelessWidget {
  const _ExpenseSummaryCard({required this.expenses});

  final List<ExpenseDto> expenses;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;
    final language = context.language;

    final total = expenses.fold<BigInt>(
      BigInt.zero,
      (sum, e) => sum + (BigInt.tryParse(e.amount) ?? BigInt.zero),
    );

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
                  Icons.account_balance_wallet_rounded,
                  color: Colors.white,
                  size: 20.sp,
                ),
              ),
              SizedBox(width: AppSize.spaceMd),
              Text(
                language.expensesTotalSpent,
                style: textStyles.titleSmall.copyWith(
                  color: Colors.white.withValues(alpha: 0.85),
                ),
              ),
              const Spacer(),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSize.spaceSm,
                  vertical: AppSize.spaceXs,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Text(
                  language.expensesCount(expenses.length),
                  style: textStyles.labelSmall.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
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
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Locked banner
// ─────────────────────────────────────────────────────────────────────────────

class _LockedBanner extends StatelessWidget {
  const _LockedBanner({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSize.spaceLg,
        vertical: AppSize.spaceMd,
      ),
      decoration: BoxDecoration(
        color: colors.infoContainer,
        borderRadius: BorderRadius.circular(AppSize.radiusLg),
      ),
      child: Row(
        children: [
          Icon(Icons.lock_rounded, size: 18.sp, color: colors.onInfoContainer),
          SizedBox(width: AppSize.spaceSm),
          Expanded(
            child: Text(
              message,
              style: context.textStyle.bodyMedium.copyWith(
                color: colors.onInfoContainer,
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
// Section title
// ─────────────────────────────────────────────────────────────────────────────

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title, this.trailing});

  final String title;
  final String? trailing;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;
    return Row(
      children: [
        Text(
          title,
          style: textStyles.titleMedium.copyWith(
            fontWeight: FontWeight.w700,
            color: colors.textPrimary,
          ),
        ),
        const Spacer(),
        if (trailing != null)
          Text(
            trailing!,
            style: textStyles.labelMedium.copyWith(color: colors.textSecondary),
          ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Expense tile
// ─────────────────────────────────────────────────────────────────────────────

class _ExpenseTile extends StatelessWidget {
  const _ExpenseTile({
    required this.expense,
    required this.payerName,
    required this.onTap,
  });

  final ExpenseDto expense;
  final String payerName;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;
    final language = context.language;
    final visual = expenseVisualFor(expense);
    final radius = BorderRadius.circular(AppSize.radiusXl);

    return Material(
      color: colors.surface,
      borderRadius: radius,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Ink(
          padding: EdgeInsets.all(AppSize.spaceLg),
          decoration: BoxDecoration(
            borderRadius: radius,
            border: Border.all(
              color: colors.outlineVariant.withValues(alpha: 0.6),
            ),
            boxShadow: [
              BoxShadow(
                color: colors.shadow.withValues(alpha: 0.05),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 48.sp,
                height: 48.sp,
                decoration: BoxDecoration(
                  color: visual.color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppSize.radiusLg),
                ),
                child: Icon(visual.icon, color: visual.color, size: 24.sp),
              ),
              SizedBox(width: AppSize.spaceMd),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      expense.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textStyles.titleMedium.copyWith(
                        fontWeight: FontWeight.w600,
                        color: colors.textPrimary,
                      ),
                    ),
                    SizedBox(height: AppSize.spaceXxs),
                    Text(
                      language.expensesPaidBy(payerName),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textStyles.bodySmall.copyWith(
                        color: colors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: AppSize.spaceSm),
              Text(
                poishaToBdtDisplay(expense.amount),
                style: textStyles.titleMedium.copyWith(
                  fontWeight: FontWeight.w700,
                  color: colors.textPrimary,
                ),
              ),
              SizedBox(width: AppSize.spaceXs),
              Icon(
                Icons.chevron_right_rounded,
                size: 20.sp,
                color: colors.textTertiary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
