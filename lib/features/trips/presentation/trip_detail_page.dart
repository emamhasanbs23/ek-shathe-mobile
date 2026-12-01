import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/router/app_routes.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/join_request_dto.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/trip_member_dto.dart';
import 'package:ek_shathe_mobile/features/settlements/presentation/riverpod/settlement_providers.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/riverpod/trip_providers.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/user_display_name.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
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
    final dateFormat = DateFormat.yMMMd();

    return Scaffold(
      appBar: AppBar(title: Text(context.language.tripsDetailTitle)),
      body: detailAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(
          child: Padding(
            padding: AppSize.pagePadding,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  error is Failure
                      ? error.toMessage(context)
                      : context.language.errorUnexpected,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: AppSize.spaceMd),
                ElevatedButton(
                  onPressed: () =>
                      ref.invalidate(tripDetailProvider(widget.tripId)),
                  child: Text(context.language.tripsRetry),
                ),
              ],
            ),
          ),
        ),
        data: (detail) {
          final trip = detail.trip;
          final title = (trip.title?.trim().isNotEmpty ?? false)
              ? trip.title!.trim()
              : trip.destination;
          final settlement =
              ref.watch(tripSettlementProvider(widget.tripId)).value;
          final allConfirmed = settlement != null &&
              (settlement.settlements.isEmpty ||
                  settlement.settlements.every(
                    (s) => s.payment?.status == 'CONFIRMED',
                  ));

          return RefreshIndicator(
            onRefresh: () async =>
                ref.invalidate(tripDetailProvider(widget.tripId)),
            child: ListView(
              padding: AppSize.pagePadding,
              children: [
                Text(
                  title,
                  style: context.textStyle.headingSmall.copyWith(
                    color: context.color.textPrimary,
                  ),
                ),
                SizedBox(height: AppSize.spaceSm),
                Text(
                  trip.destination,
                  style: context.textStyle.bodyLarge.copyWith(
                    color: context.color.textSecondary,
                  ),
                ),
                if (trip.origin != null && trip.origin!.trim().isNotEmpty)
                  Text(
                    '${context.language.tripsOriginLabel}: ${trip.origin}',
                    style: context.textStyle.bodyMedium.copyWith(
                      color: context.color.textSecondary,
                    ),
                  ),
                SizedBox(height: AppSize.spaceSm),
                Text(
                  '${dateFormat.format(trip.startDate)} – ${dateFormat.format(trip.endDate)}',
                ),
                Text(
                  '${trip.status} · ${trip.memberCount}/${trip.capacity} members · ${trip.seatsLeft} seats left',
                ),
                if (trip.description != null &&
                    trip.description!.trim().isNotEmpty) ...[
                  SizedBox(height: AppSize.spaceMd),
                  Text(trip.description!),
                ],
                if (trip.status == 'SETTLING') ...[
                  SizedBox(height: AppSize.spaceMd),
                  Text(
                    allConfirmed
                        ? context.language.tripsAllSettledBanner
                        : context.language.tripsSettlingBanner,
                    style: context.textStyle.bodyMedium.copyWith(
                      color: context.color.textSecondary,
                    ),
                  ),
                ],
                if (trip.status == 'COMPLETED') ...[
                  SizedBox(height: AppSize.spaceMd),
                  Text(
                    context.language.tripsCompletedBanner,
                    style: context.textStyle.bodyMedium.copyWith(
                      color: context.color.textSecondary,
                    ),
                  ),
                ],
                if ((detail.role == TripViewerRole.organizer ||
                        detail.role == TripViewerRole.member) &&
                    (trip.status == 'STARTED' ||
                        trip.status == 'SETTLING' ||
                        trip.status == 'COMPLETED')) ...[
                  SizedBox(height: AppSize.spaceLg),
                  ElevatedButton(
                    onPressed: () => context.push(
                      AppRoutePaths.tripExpensesPath(widget.tripId),
                    ),
                    child: Text(context.language.tripsExpensesAction),
                  ),
                  SizedBox(height: AppSize.spaceSm),
                  OutlinedButton(
                    onPressed: () => context.push(
                      AppRoutePaths.tripBalancesPath(widget.tripId),
                    ),
                    child: Text(context.language.tripsBalancesAction),
                  ),
                ],
                if (detail.role == TripViewerRole.organizer &&
                    trip.status == 'STARTED') ...[
                  SizedBox(height: AppSize.spaceMd),
                  ElevatedButton(
                    onPressed: actionBusy
                        ? null
                        : () async {
                            final result = await ref
                                .read(
                                  settlementActionControllerProvider.notifier,
                                )
                                .generate(widget.tripId);
                            if (!mounted) return;
                            final messenger = ScaffoldMessenger.of(context);
                            if (result == null) {
                              final err =
                                  ref.read(settlementActionControllerProvider)
                                      .error;
                              messenger.showSnackBar(
                                SnackBar(
                                  content: Text(
                                    err is Failure
                                        ? err.toMessage(context)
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
                              ref.invalidate(
                                tripDetailProvider(widget.tripId),
                              );
                            }
                          },
                    child: Text(context.language.tripsEndAndSettle),
                  ),
                ],
                if (detail.role == TripViewerRole.organizer &&
                    trip.status == 'SETTLING') ...[
                  SizedBox(height: AppSize.spaceMd),
                  ElevatedButton(
                    onPressed: actionBusy || !allConfirmed
                        ? null
                        : () => _runAction(
                              () => ref
                                  .read(tripActionControllerProvider.notifier)
                                  .completeTrip(tripId: widget.tripId),
                            ),
                    child: Text(context.language.tripsCompleteTrip),
                  ),
                ],
                SizedBox(height: AppSize.spaceLg),
                Text(
                  context.language.tripsMembersTitle,
                  style: context.textStyle.bodyLarge.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                ...detail.members.map(_memberTile),
                if (detail.role == TripViewerRole.nonMember) ...[
                  SizedBox(height: AppSize.spaceLg),
                  if (trip.status == 'OPEN' && trip.seatsLeft > 0) ...[
                    TextField(
                      controller: _joinMessageController,
                      decoration: InputDecoration(
                        labelText: context.language.tripsJoinMessageLabel,
                      ),
                      maxLines: 2,
                    ),
                    SizedBox(height: AppSize.spaceMd),
                    ElevatedButton(
                      onPressed: actionBusy
                          ? null
                          : () => _runAction(
                                () => ref
                                    .read(tripActionControllerProvider.notifier)
                                    .join(
                                      tripId: widget.tripId,
                                      message: _joinMessageController.text
                                              .trim()
                                              .isEmpty
                                          ? null
                                          : _joinMessageController.text.trim(),
                                    ),
                              ),
                      child: Text(context.language.tripsRequestJoin),
                    ),
                  ] else
                    Text(
                      trip.status != 'OPEN'
                          ? context.language.tripsJoinNotOpen
                          : context.language.tripsJoinFull,
                      style: context.textStyle.bodyMedium.copyWith(
                        color: context.color.textSecondary,
                      ),
                    ),
                ],
                if (detail.role == TripViewerRole.organizer &&
                    trip.status == 'OPEN') ...[
                  SizedBox(height: AppSize.spaceLg),
                  Text(
                    context.language.tripsPendingRequestsTitle,
                    style: context.textStyle.bodyLarge.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (detail.pendingRequests.isEmpty)
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: AppSize.spaceSm),
                      child: Text(
                        context.language.tripsNoPendingRequests,
                        style: context.textStyle.bodyMedium.copyWith(
                          color: context.color.textSecondary,
                        ),
                      ),
                    )
                  else
                    ...detail.pendingRequests.map(
                      (request) => _pendingTile(request, actionBusy),
                    ),
                  SizedBox(height: AppSize.spaceLg),
                  ElevatedButton(
                    onPressed: actionBusy || trip.memberCount < 2
                        ? null
                        : () => _runAction(
                              () => ref
                                  .read(tripActionControllerProvider.notifier)
                                  .updateStatus(
                                    tripId: widget.tripId,
                                    status: 'STARTED',
                                  ),
                            ),
                    child: Text(context.language.tripsStartTrip),
                  ),
                  if (trip.memberCount < 2) ...[
                    SizedBox(height: AppSize.spaceXs),
                    Text(
                      context.language.tripsStartNeedsMembers,
                      style: context.textStyle.bodyMedium.copyWith(
                        color: context.color.textSecondary,
                      ),
                    ),
                  ],
                  SizedBox(height: AppSize.spaceSm),
                  OutlinedButton(
                    onPressed: actionBusy
                        ? null
                        : () => _runAction(
                              () => ref
                                  .read(tripActionControllerProvider.notifier)
                                  .updateStatus(
                                    tripId: widget.tripId,
                                    status: 'CANCELLED',
                                  ),
                            ),
                    child: Text(context.language.tripsCancelTrip),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _memberTile(TripMemberDto member) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.person_outline),
      title: Text(
        userDisplayName(member.userId, userName: member.userName),
      ),
      subtitle: Text(member.role),
    );
  }

  Widget _pendingTile(JoinRequestDto request, bool actionBusy) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: AppSize.spaceXs),
      child: Padding(
        padding: EdgeInsets.all(AppSize.spaceMd),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              userDisplayName(request.userId, userName: request.userName),
            ),
            if (request.message != null && request.message!.trim().isNotEmpty)
              Text(
                request.message!,
                style: context.textStyle.bodyMedium.copyWith(
                  color: context.color.textSecondary,
                ),
              ),
            SizedBox(height: AppSize.spaceSm),
            // material_ui filled/outlined buttons use min width Infinity;
            // a bare Row passes unbounded width and crashes layout.
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: actionBusy
                        ? null
                        : () => _runAction(
                              () => ref
                                  .read(tripActionControllerProvider.notifier)
                                  .accept(
                                    tripId: widget.tripId,
                                    requestId: request.id,
                                  ),
                            ),
                    child: Text(context.language.tripsAccept),
                  ),
                ),
                SizedBox(width: AppSize.spaceSm),
                Expanded(
                  child: OutlinedButton(
                    onPressed: actionBusy
                        ? null
                        : () => _runAction(
                              () => ref
                                  .read(tripActionControllerProvider.notifier)
                                  .reject(
                                    tripId: widget.tripId,
                                    requestId: request.id,
                                  ),
                            ),
                    child: Text(context.language.tripsReject),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
