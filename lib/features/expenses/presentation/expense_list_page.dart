import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/router/app_routes.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:ek_shathe_mobile/core/widgets/curved_app_bar.dart';
import 'package:ek_shathe_mobile/features/expenses/presentation/money_format.dart';
import 'package:ek_shathe_mobile/features/expenses/presentation/riverpod/expense_providers.dart';
import 'package:ek_shathe_mobile/features/settlements/presentation/riverpod/settlement_providers.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/riverpod/trip_providers.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/user_display_name.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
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

    return CurvedAppBarScaffold(
      title: context.language.expensesTitle,
      showBackButton: true,
      floatingActionButton: locked
          ? null
          : FloatingActionButton(
              onPressed: () => context.push(
                AppRoutePaths.tripExpenseCreatePath(tripId),
              ),
              child: const Icon(Icons.add),
            ),
      body: expensesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(
          child: Padding(
            padding: EdgeInsets.all(AppSize.spaceLg),
            child: Text(
              error is Failure ? error.message : context.language.errorUnexpected,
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
              padding: EdgeInsets.all(AppSize.spaceMd),
              children: [
                if (locked)
                  Padding(
                    padding: EdgeInsets.only(bottom: AppSize.spaceMd),
                    child: Text(
                      context.language.expensesLedgerLocked,
                      style: context.textStyle.bodyMedium.copyWith(
                        color: context.color.textSecondary,
                      ),
                    ),
                  ),
                if (expenses.isEmpty)
                  Padding(
                    padding: EdgeInsets.only(top: AppSize.spaceXl),
                    child: Text(
                      context.language.expensesEmpty,
                      textAlign: TextAlign.center,
                      style: context.textStyle.bodyMedium.copyWith(
                        color: context.color.textSecondary,
                      ),
                    ),
                  )
                else
                  ...expenses.map(
                    (expense) => ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(expense.title),
                      subtitle: Text(
                        '${expense.type} · paid by ${nameForUser(expense.paidBy, names)}',
                      ),
                      trailing: Text(poishaToBdtLabel(expense.amount)),
                      onTap: () => context.push(
                        AppRoutePaths.tripExpenseDetailPath(
                          tripId,
                          expense.id,
                        ),
                      ),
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
