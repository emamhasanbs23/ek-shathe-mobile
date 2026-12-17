import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:ek_shathe_mobile/core/widgets/curved_app_bar.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/riverpod/auth_providers.dart';
import 'package:ek_shathe_mobile/features/expenses/presentation/money_format.dart';
import 'package:ek_shathe_mobile/features/expenses/presentation/riverpod/expense_providers.dart';
import 'package:ek_shathe_mobile/features/settlements/presentation/riverpod/settlement_providers.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/riverpod/trip_providers.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/user_display_name.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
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
  final _adjAmountController = TextEditingController();
  final _adjReasonController = TextEditingController();

  @override
  void dispose() {
    _adjAmountController.dispose();
    _adjReasonController.dispose();
    super.dispose();
  }

  Future<void> _showMessage(String message) async {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final expenseAsync =
        ref.watch(expenseDetailProvider(widget.tripId, widget.expenseId));
    final adjustmentsAsync =
        ref.watch(expenseAdjustmentsProvider(widget.tripId, widget.expenseId));
    final detailAsync = ref.watch(tripDetailProvider(widget.tripId));
    final settlementAsync = ref.watch(tripSettlementProvider(widget.tripId));
    final userAsync = ref.watch(currentUserProvider);
    final busy = ref.watch(expenseActionControllerProvider).isLoading;
    final locked = settlementAsync.value != null;
    final userId = int.tryParse(userAsync.value?.id ?? '');
    final organizerId = detailAsync.value?.trip.organizerId;
    final names = memberNameMap(detailAsync.value?.members ?? const []);
    final expense = expenseAsync.value;
    final canMutate = !locked &&
        expense != null &&
        userId != null &&
        (userId == expense.createdBy || userId == organizerId);

    return CurvedAppBarScaffold(
      title: context.language.expensesDetailTitle,
      showBackButton: true,
      actions: [
        if (canMutate)
          CurvedAppBarIconButton(
            icon: Icons.delete_outline,
            onPressed: busy
                ? () {}
                : () async {
                    final ok = await ref
                        .read(expenseActionControllerProvider.notifier)
                        .delete(
                          tripId: widget.tripId,
                          expenseId: widget.expenseId,
                        );
                    if (!mounted) return;
                    if (ok) {
                      context.pop();
                    } else {
                      final err =
                          ref.read(expenseActionControllerProvider).error;
                      await _showMessage(
                        err is Failure
                            ? err.message
                            : context.language.errorUnexpected,
                      );
                    }
                  },
          ),
      ],
      body: expenseAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(
          child: Text(error is Failure ? error.message : '$error'),
        ),
        data: (expense) {
          return ListView(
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
              Text(
                expense.title,
                style: context.textStyle.headingSmall,
              ),
              SizedBox(height: AppSize.spaceSm),
              Text(poishaToBdtLabel(expense.amount)),
              Text(
                '${expense.type} · paid by ${nameForUser(expense.paidBy, names)}',
              ),
              SizedBox(height: AppSize.spaceLg),
              Text(
                context.language.expensesSharesTitle,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              ...expense.participants.map(
                (p) => ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(nameForUser(p.userId, names)),
                  trailing: Text(poishaToBdtLabel(p.shareAmount)),
                ),
              ),
              SizedBox(height: AppSize.spaceLg),
              Text(
                context.language.expensesAdjustmentsTitle,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              adjustmentsAsync.when(
                loading: () => const Padding(
                  padding: EdgeInsets.all(8),
                  child: CircularProgressIndicator(),
                ),
                error: (error, _) => Text(
                  error is Failure ? error.message : '$error',
                ),
                data: (adjustments) {
                  if (adjustments.isEmpty) {
                    return Text(
                      context.language.expensesNoAdjustments,
                      style: context.textStyle.bodyMedium.copyWith(
                        color: context.color.textSecondary,
                      ),
                    );
                  }
                  return Column(
                    children: adjustments
                        .map(
                          (a) => ListTile(
                            contentPadding: EdgeInsets.zero,
                            title: Text(poishaToBdtLabel(a.amount)),
                            subtitle: Text(a.reason),
                          ),
                        )
                        .toList(),
                  );
                },
              ),
              if (canMutate) ...[
                SizedBox(height: AppSize.spaceLg),
                TextField(
                  controller: _adjAmountController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                    signed: true,
                  ),
                  decoration: InputDecoration(
                    labelText: context.language.expensesAdjustmentAmountLabel,
                  ),
                ),
                SizedBox(height: AppSize.spaceSm),
                TextField(
                  controller: _adjReasonController,
                  decoration: InputDecoration(
                    labelText: context.language.expensesAdjustmentReasonLabel,
                  ),
                ),
                SizedBox(height: AppSize.spaceMd),
                ElevatedButton(
                  onPressed: busy
                      ? null
                      : () async {
                          final amount =
                              bdtToPoisha(_adjAmountController.text);
                          final reason = _adjReasonController.text.trim();
                          if (amount == null ||
                              amount == '0' ||
                              reason.isEmpty) {
                            await _showMessage(
                              context.language.expensesFormIncomplete,
                            );
                            return;
                          }
                          final ok = await ref
                              .read(expenseActionControllerProvider.notifier)
                              .addAdjustment(
                                tripId: widget.tripId,
                                expenseId: widget.expenseId,
                                amount: amount,
                                reason: reason,
                              );
                          if (!mounted) return;
                          if (ok) {
                            _adjAmountController.clear();
                            _adjReasonController.clear();
                            await _showMessage(
                              context.language.tripsActionSuccess,
                            );
                          } else {
                            final err = ref
                                .read(expenseActionControllerProvider)
                                .error;
                            await _showMessage(
                              err is Failure
                                  ? err.message
                                  : context.language.errorUnexpected,
                            );
                          }
                        },
                  child: Text(context.language.expensesAddAdjustment),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}
