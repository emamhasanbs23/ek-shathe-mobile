import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/router/app_routes.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/widgets/curved_app_bar.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/riverpod/auth_providers.dart';
import 'package:ek_shathe_mobile/features/expenses/presentation/money_format.dart';
import 'package:ek_shathe_mobile/features/expenses/presentation/riverpod/expense_providers.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/riverpod/trip_providers.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/user_display_name.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class CreateExpensePage extends ConsumerStatefulWidget {
  const CreateExpensePage({super.key, required this.tripId});

  final int tripId;

  @override
  ConsumerState<CreateExpensePage> createState() => _CreateExpensePageState();
}

class _CreateExpensePageState extends ConsumerState<CreateExpensePage> {
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();
  String _type = 'SHARED';
  int? _paidBy;
  final Set<int> _participants = {};
  String? _formError;

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  Future<void> _submit(List<int> memberIds) async {
    final title = _titleController.text.trim();
    final poisha = bdtToPositivePoisha(_amountController.text);
    final paidBy = _paidBy;
    if (title.isEmpty || poisha == null || paidBy == null) {
      setState(() => _formError = context.language.expensesFormIncomplete);
      return;
    }
    if (_type == 'SHARED' && _participants.isEmpty) {
      setState(() => _formError = context.language.expensesSelectParticipants);
      return;
    }

    setState(() => _formError = null);
    final expense = await ref
        .read(expenseActionControllerProvider.notifier)
        .create(
          tripId: widget.tripId,
          title: title,
          amount: poisha,
          paidBy: paidBy,
          type: _type,
          participantUserIds:
              _type == 'SHARED' ? _participants.toList() : null,
        );
    if (!mounted) return;
    if (expense == null) {
      final err = ref.read(expenseActionControllerProvider).error;
      setState(() {
        _formError = err is Failure
            ? err.message
            : context.language.errorUnexpected;
      });
      return;
    }
    context.go(AppRoutePaths.tripExpenseDetailPath(widget.tripId, expense.id));
  }

  @override
  Widget build(BuildContext context) {
    final detailAsync = ref.watch(tripDetailProvider(widget.tripId));
    final userAsync = ref.watch(currentUserProvider);
    final busy = ref.watch(expenseActionControllerProvider).isLoading;

    return CurvedAppBarScaffold(
      title: context.language.expensesCreateTitle,
      showBackButton: true,
      body: detailAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(
          child: Text(error is Failure ? error.message : '$error'),
        ),
        data: (detail) {
          final names = memberNameMap(detail.members);
          final memberIds = names.keys.toList()..sort();
          final currentId = int.tryParse(userAsync.value?.id ?? '');
          _paidBy ??=
              currentId ?? (memberIds.isNotEmpty ? memberIds.first : null);
          if (_type == 'SHARED' &&
              _participants.isEmpty &&
              memberIds.isNotEmpty) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (!mounted) return;
              setState(() => _participants.addAll(memberIds));
            });
          }

          return ListView(
            padding: EdgeInsets.all(AppSize.spaceMd),
            children: [
              TextField(
                controller: _titleController,
                decoration: InputDecoration(
                  labelText: context.language.expensesTitleLabel,
                ),
              ),
              SizedBox(height: AppSize.spaceMd),
              TextField(
                controller: _amountController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: context.language.expensesAmountBdtLabel,
                ),
              ),
              SizedBox(height: AppSize.spaceMd),
              DropdownButtonFormField<String>(
                initialValue: _type,
                decoration: InputDecoration(
                  labelText: context.language.expensesTypeLabel,
                ),
                items: [
                  DropdownMenuItem(
                    value: 'SHARED',
                    child: Text(context.language.expensesTypeShared),
                  ),
                  DropdownMenuItem(
                    value: 'PERSONAL',
                    child: Text(context.language.expensesTypePersonal),
                  ),
                ],
                onChanged: busy
                    ? null
                    : (value) {
                        if (value == null) return;
                        setState(() {
                          _type = value;
                          if (value == 'SHARED') {
                            _participants
                              ..clear()
                              ..addAll(memberIds);
                          } else {
                            _participants.clear();
                          }
                        });
                      },
              ),
              SizedBox(height: AppSize.spaceMd),
              DropdownButtonFormField<int>(
                initialValue: _paidBy,
                decoration: InputDecoration(
                  labelText: context.language.expensesPaidByLabel,
                ),
                items: memberIds
                    .map(
                      (id) => DropdownMenuItem(
                        value: id,
                        child: Text(nameForUser(id, names)),
                      ),
                    )
                    .toList(),
                onChanged: busy
                    ? null
                    : (value) => setState(() => _paidBy = value),
              ),
              if (_type == 'SHARED') ...[
                SizedBox(height: AppSize.spaceLg),
                Text(
                  context.language.expensesParticipantsLabel,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                ...memberIds.map(
                  (id) => CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(nameForUser(id, names)),
                    value: _participants.contains(id),
                    onChanged: busy
                        ? null
                        : (checked) {
                            setState(() {
                              if (checked == true) {
                                _participants.add(id);
                              } else {
                                _participants.remove(id);
                              }
                            });
                          },
                  ),
                ),
              ],
              if (_formError != null) ...[
                SizedBox(height: AppSize.spaceMd),
                Text(
                  _formError!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ],
              SizedBox(height: AppSize.spaceLg),
              ElevatedButton(
                onPressed: busy ? null : () => _submit(memberIds),
                child: busy
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(context.language.expensesCreateSubmit),
              ),
            ],
          );
        },
      ),
    );
  }
}
