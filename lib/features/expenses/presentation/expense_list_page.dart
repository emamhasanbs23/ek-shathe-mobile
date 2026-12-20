import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/router/app_routes.dart';
import 'package:ek_shathe_mobile/core/theme/app_palette.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:ek_shathe_mobile/core/widgets/empty_state.dart';
import 'package:ek_shathe_mobile/features/expenses/data/models/expense_dto.dart';
import 'package:ek_shathe_mobile/features/expenses/presentation/expense_visual.dart';
import 'package:ek_shathe_mobile/features/expenses/presentation/money_format.dart';
import 'package:ek_shathe_mobile/features/expenses/presentation/riverpod/expense_providers.dart';
import 'package:ek_shathe_mobile/features/settlements/presentation/riverpod/settlement_providers.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/riverpod/trip_providers.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/user_display_name.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/widgets/detail_kit.dart';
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
    final colors = context.color;

    return DetailPage(
      eyebrow: tripDisplayName(detailAsync.value?.trip),
      title: language.expensesTitle,
      onRefresh: () async {
        ref
          ..invalidate(tripExpensesProvider(tripId))
          ..invalidate(tripSettlementProvider(tripId));
      },
      floatingActionButton: locked
          ? null
          : _AddExpenseButton(
              label: language.expensesCreateTitle,
              onPressed: () =>
                  context.push(AppRoutePaths.tripExpenseCreatePath(tripId)),
            ),
      children: expensesAsync.when(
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
        data: (expenses) => [
          _TotalCard(expenses: expenses),
          if (locked) ...[
            SizedBox(height: AppSize.spaceMd),
            DetailBanner(
              icon: Icons.lock_rounded,
              message: language.expensesLedgerLocked,
              color: colors.textSecondary,
            ),
          ],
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
            DetailSectionLabel(language.expensesAllTitle),
            GroupCard(
              dividerIndent: AppSize.spaceLg + 40.r + AppSize.spaceMd,
              children: [
                for (final expense in expenses)
                  _ExpenseRow(
                    expense: expense,
                    payerName: nameForUser(expense.paidBy, names),
                    onTap: () => context.push(
                      AppRoutePaths.tripExpenseDetailPath(tripId, expense.id),
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _TotalCard extends StatelessWidget {
  const _TotalCard({required this.expenses});

  final List<ExpenseDto> expenses;

  @override
  Widget build(BuildContext context) {
    final total = expenses.fold<BigInt>(
      BigInt.zero,
      (sum, e) => sum + (BigInt.tryParse(e.amount) ?? BigInt.zero),
    );

    return NavyCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                NavyLabel(context.language.expensesTotalSpent),
                SizedBox(height: AppSize.spaceXs),
                NavyAmount(poishaToBdtDisplay(total.toString())),
              ],
            ),
          ),
          SizedBox(width: AppSize.spaceSm),
          Container(
            margin: EdgeInsets.only(bottom: AppSize.spaceXs),
            padding: EdgeInsets.symmetric(
              horizontal: AppSize.spaceSm,
              vertical: AppSize.spaceXs,
            ),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(AppSize.radius),
            ),
            child: Text(
              context.language.expensesCount(expenses.length),
              style: context.textStyle.labelSmall.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ExpenseRow extends StatelessWidget {
  const _ExpenseRow({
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
    final visual = expenseVisualFor(expense);

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppSize.spaceLg,
          vertical: AppSize.spaceMd,
        ),
        child: Row(
          children: [
            TintedIcon(icon: visual.icon, color: visual.color),
            SizedBox(width: AppSize.spaceMd),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    expense.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textStyles.titleSmall.copyWith(
                      fontWeight: FontWeight.w600,
                      color: colors.textPrimary,
                    ),
                  ),
                  SizedBox(height: AppSize.spaceXxs),
                  Text(
                    context.language.expensesPaidBy(payerName),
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
              bdtCompact(expense.amount),
              style: textStyles.titleSmall.copyWith(
                fontWeight: FontWeight.w700,
                color: colors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AddExpenseButton extends StatelessWidget {
  const _AddExpenseButton({required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.extended(
      onPressed: onPressed,
      backgroundColor: AppPalette.accent,
      foregroundColor: Colors.white,
      elevation: 3,
      // Standard app radius instead of a full pill.
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSize.radius),
      ),
      icon: Icon(Icons.add_rounded, size: 20.sp),
      label: Text(
        label,
        style: context.textStyle.labelLarge.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
