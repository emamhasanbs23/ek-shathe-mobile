import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:ek_shathe_mobile/core/widgets/curved_app_bar.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/riverpod/auth_providers.dart';
import 'package:ek_shathe_mobile/features/expenses/presentation/money_format.dart';
import 'package:ek_shathe_mobile/features/expenses/presentation/riverpod/expense_providers.dart';
import 'package:ek_shathe_mobile/features/settlements/data/models/settlement_dto.dart';
import 'package:ek_shathe_mobile/features/settlements/presentation/riverpod/settlement_providers.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/riverpod/trip_providers.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/user_display_name.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

bool _allPaymentsConfirmed(SettlementSnapshotDto? snapshot) {
  if (snapshot == null) return false;
  if (snapshot.settlements.isEmpty) return true;
  return snapshot.settlements.every(
    (s) => s.payment?.status == 'CONFIRMED',
  );
}

class BalancesSettlementPage extends ConsumerWidget {
  const BalancesSettlementPage({super.key, required this.tripId});

  final int tripId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final balancesAsync = ref.watch(tripBalancesProvider(tripId));
    final settlementAsync = ref.watch(tripSettlementProvider(tripId));
    final detailAsync = ref.watch(tripDetailProvider(tripId));
    final userAsync = ref.watch(currentUserProvider);
    final busy = ref.watch(settlementActionControllerProvider).isLoading ||
        ref.watch(tripActionControllerProvider).isLoading;
    final userId = int.tryParse(userAsync.value?.id ?? '');
    final trip = detailAsync.value?.trip;
    final isOrganizer = userId != null &&
        userId == trip?.organizerId;
    final names = memberNameMap(detailAsync.value?.members ?? const []);
    final snapshot = settlementAsync.value;
    final allConfirmed = _allPaymentsConfirmed(snapshot);
    final status = trip?.status;

    return CurvedAppBarScaffold(
      title: context.language.settlementsTitle,
      showBackButton: true,
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(tripBalancesProvider(tripId));
          ref.invalidate(tripSettlementProvider(tripId));
          ref.invalidate(tripDetailProvider(tripId));
        },
        child: ListView(
          padding: EdgeInsets.all(AppSize.spaceMd),
          children: [
            if (status == 'SETTLING') ...[
              Text(
                allConfirmed
                    ? context.language.tripsAllSettledBanner
                    : context.language.tripsSettlingBanner,
                style: context.textStyle.bodyMedium.copyWith(
                  color: context.color.textSecondary,
                ),
              ),
              SizedBox(height: AppSize.spaceMd),
            ],
            if (status == 'COMPLETED') ...[
              Text(
                context.language.tripsCompletedBanner,
                style: context.textStyle.bodyMedium.copyWith(
                  color: context.color.textSecondary,
                ),
              ),
              SizedBox(height: AppSize.spaceMd),
            ],
            Text(
              context.language.settlementsBalancesTitle,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            balancesAsync.when(
              loading: () => const Padding(
                padding: EdgeInsets.all(16),
                child: Center(child: CircularProgressIndicator()),
              ),
              error: (error, _) => Text(
                error is Failure ? error.message : '$error',
              ),
              data: (balances) {
                if (balances.isEmpty) {
                  return Text(
                    context.language.settlementsNoBalances,
                    style: context.textStyle.bodyMedium.copyWith(
                      color: context.color.textSecondary,
                    ),
                  );
                }
                return Column(
                  children: balances
                      .map(
                        (b) => ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(nameForUser(b.userId, names)),
                          subtitle: Text(
                            'paid ${poishaToBdtLabel(b.totalPaid)} · owed ${poishaToBdtLabel(b.totalOwed)}',
                          ),
                          trailing: Text(poishaToBdtLabel(b.net)),
                        ),
                      )
                      .toList(),
                );
              },
            ),
            SizedBox(height: AppSize.spaceLg),
            if (snapshot == null) ...[
              if (isOrganizer && status == 'STARTED')
                ElevatedButton(
                  onPressed: busy
                      ? null
                      : () async {
                          final result = await ref
                              .read(settlementActionControllerProvider.notifier)
                              .generate(tripId);
                          if (!context.mounted) return;
                          final messenger = ScaffoldMessenger.of(context);
                          if (result == null) {
                            final err = ref
                                .read(settlementActionControllerProvider)
                                .error;
                            messenger.showSnackBar(
                              SnackBar(
                                content: Text(
                                  err is Failure
                                      ? err.message
                                      : context.language.errorUnexpected,
                                ),
                              ),
                            );
                          } else {
                            messenger.showSnackBar(
                              SnackBar(
                                content: Text(
                                  context.language.settlementsGenerated,
                                ),
                              ),
                            );
                          }
                        },
                  child: Text(context.language.settlementsGenerate),
                )
              else if (status == 'STARTED')
                Text(
                  context.language.settlementsWaitingOrganizer,
                  style: context.textStyle.bodyMedium.copyWith(
                    color: context.color.textSecondary,
                  ),
                ),
            ] else ...[
              Text(
                context.language.settlementsTransfersTitle,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              if (allConfirmed && status == 'SETTLING') ...[
                SizedBox(height: AppSize.spaceSm),
                Text(
                  context.language.settlementsAllConfirmed,
                  style: context.textStyle.bodyMedium.copyWith(
                    color: context.color.textSecondary,
                  ),
                ),
              ],
              ...snapshot.settlements.map((SettlementDto s) {
                final payStatus = s.payment?.status ?? 'PENDING';
                final isPayer = userId == s.fromUserId;
                final isReceiver = userId == s.toUserId;
                final canAct = status == 'SETTLING';
                return Card(
                  margin: EdgeInsets.only(bottom: AppSize.spaceSm),
                  child: Padding(
                    padding: EdgeInsets.all(AppSize.spaceMd),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${nameForUser(s.fromUserId, names)} → ${nameForUser(s.toUserId, names)} · ${poishaToBdtLabel(s.amount)}',
                        ),
                        Text(payStatus),
                        if (canAct && isPayer && payStatus == 'PENDING')
                          TextButton(
                            onPressed: busy
                                ? null
                                : () => ref
                                    .read(
                                      settlementActionControllerProvider
                                          .notifier,
                                    )
                                    .markPaid(
                                      tripId: tripId,
                                      settlementId: s.id,
                                    ),
                            child: Text(context.language.settlementsMarkPaid),
                          ),
                        if (canAct && isReceiver && payStatus == 'MARKED_PAID')
                          TextButton(
                            onPressed: busy
                                ? null
                                : () => ref
                                    .read(
                                      settlementActionControllerProvider
                                          .notifier,
                                    )
                                    .confirm(
                                      tripId: tripId,
                                      settlementId: s.id,
                                    ),
                            child: Text(context.language.settlementsConfirm),
                          ),
                      ],
                    ),
                  ),
                );
              }),
              if (isOrganizer && status == 'SETTLING') ...[
                SizedBox(height: AppSize.spaceMd),
                ElevatedButton(
                  onPressed: busy || !allConfirmed
                      ? null
                      : () async {
                          final ok = await ref
                              .read(tripActionControllerProvider.notifier)
                              .completeTrip(tripId: tripId);
                          if (!context.mounted) return;
                          final messenger = ScaffoldMessenger.of(context);
                          if (!ok) {
                            final err =
                                ref.read(tripActionControllerProvider).error;
                            messenger.showSnackBar(
                              SnackBar(
                                content: Text(
                                  err is Failure
                                      ? err.message
                                      : context.language.errorUnexpected,
                                ),
                              ),
                            );
                          } else {
                            messenger.showSnackBar(
                              SnackBar(
                                content: Text(
                                  context.language.settlementsCompleted,
                                ),
                              ),
                            );
                          }
                        },
                  child: Text(context.language.settlementsCompleteTrip),
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }
}
