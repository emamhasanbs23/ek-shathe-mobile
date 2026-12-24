import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/surface_roles.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:ek_shathe_mobile/core/widgets/app_button.dart';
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
import 'package:ek_shathe_mobile/features/trips/presentation/widgets/detail_kit.dart';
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
      builder: (_) => const _DeleteExpenseDialog(),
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
    final created = expense?.createdAt?.toLocal();

    return DetailPage(
      eyebrow: created == null
          ? null
          : '${DateFormat.yMMMd().format(created)} · '
                '${DateFormat.jm().format(created)}',
      barTitle: language.expensesDetailTitle,
      title: expense?.title ?? language.expensesDetailTitle,
      action: canMutate
          ? CurvedAppBarIconButton(
              icon: Icons.delete_outline_rounded,
              iconColor: const Color(0xFFFF8A80),
              tooltip: language.expensesDeleteConfirm,
              onPressed: busy ? null : _delete,
            )
          : null,
      onRefresh: () async {
        ref.invalidate(expenseDetailProvider(widget.tripId, widget.expenseId));
      },
      children: expenseAsync.when(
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
        data: (expense) => [
          _AmountCard(
            expense: expense,
            payer: infoForUser(expense.paidBy, memberInfo),
          ),
          if (expense.receiptUrl != null &&
              expense.receiptUrl!.trim().isNotEmpty) ...[
            DetailSectionLabel(language.expensesReceiptSection),
            _ReceiptCard(url: expense.receiptUrl!.trim()),
          ],
          if (locked) ...[
            SizedBox(height: AppSize.spaceMd),
            DetailBanner(
              icon: Icons.lock_rounded,
              message: language.expensesLedgerLocked,
              color: colors.textSecondary,
            ),
          ],
          DetailSectionLabel(
            language.expensesSplitBetween(expense.participants.length),
          ),
          GroupCard(
            dividerIndent: AppSize.spaceLg + 36.r + AppSize.spaceMd,
            children: [
              for (final p in expense.participants)
                _ShareRow(
                  info: infoForUser(p.userId, memberInfo),
                  isPayer: p.userId == expense.paidBy,
                  isMe: p.userId == userId,
                  share: p.shareAmount,
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AmountCard extends StatelessWidget {
  const _AmountCard({required this.expense, required this.payer});

  final ExpenseDto expense;
  final MemberDisplayInfo payer;

  @override
  Widget build(BuildContext context) {
    final visual = expenseVisualFor(expense);

    return NavyCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              TintedIcon(
                icon: visual.icon,
                color: visual.color,
                size: 48.r,
                background: Colors.white,
              ),
              SizedBox(width: AppSize.spaceMd),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    NavyLabel(context.language.expensesAmountLabel),
                    NavyAmount(poishaToBdtDisplay(expense.amount)),
                  ],
                ),
              ),
            ],
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: AppSize.spaceMd),
            child: Divider(
              height: 1,
              thickness: 1,
              color: Colors.white.withValues(alpha: 0.14),
            ),
          ),
          Row(
            children: [
              MemberAvatar(
                name: payer.name,
                imageUrl: payer.avatarUrl,
                size: 32,
              ),
              SizedBox(width: AppSize.spaceSm),
              Expanded(
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: '${context.language.expensesPaidByLabel} ',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.75),
                        ),
                      ),
                      TextSpan(
                        text: payer.name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textStyle.bodyMedium,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ReceiptCard extends StatelessWidget {
  const _ReceiptCard({required this.url});

  final String url;

  void _open(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return Dialog(
          insetPadding: EdgeInsets.all(AppSize.spaceLg),
          backgroundColor: Colors.black,
          child: Stack(
            children: [
              InteractiveViewer(
                child: Image.network(
                  url,
                  fit: BoxFit.contain,
                  errorBuilder: (_, _, _) => const SizedBox.shrink(),
                ),
              ),
              Positioned(
                top: 4,
                right: 4,
                child: IconButton(
                  onPressed: () => Navigator.of(dialogContext).pop(),
                  icon: const Icon(Icons.close_rounded, color: Colors.white),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppSize.radius);
    return Material(
      color: context.raisedSurface,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: BorderSide(
          color: context.color.outlineVariant.withValues(alpha: 0.4),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => _open(context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.network(
              url,
              height: 180.h,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Padding(
                padding: EdgeInsets.all(AppSize.spaceLg),
                child: Text(
                  context.language.errorUnexpected,
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(AppSize.spaceMd),
              child: Text(
                context.language.expensesReceiptOpen,
                textAlign: TextAlign.center,
                style: context.textStyle.labelLarge.copyWith(
                  color: context.brandAccent,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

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

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSize.spaceLg,
        vertical: AppSize.spaceMd,
      ),
      child: Row(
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
                if (isPayer) ...[
                  SizedBox(width: AppSize.spaceXs),
                  Flexible(
                    child: DetailPill(
                      label: language.expensesPayerTag,
                      color: colors.success,
                    ),
                  ),
                ],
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
      ),
    );
  }
}

class _DeleteExpenseDialog extends StatelessWidget {
  const _DeleteExpenseDialog();

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;
    final language = context.language;

    return Dialog(
      backgroundColor: colors.surface,
      surfaceTintColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(horizontal: AppSize.space2xl),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSize.radius),
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          AppSize.space2xl,
          AppSize.space2xl,
          AppSize.space2xl,
          AppSize.spaceLg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64.sp,
              height: 64.sp,
              decoration: BoxDecoration(
                color: colors.errorContainer,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.delete_outline_rounded,
                size: 32.sp,
                color: colors.error,
              ),
            ),
            SizedBox(height: AppSize.spaceLg),
            Text(
              language.expensesDeleteTitle,
              textAlign: TextAlign.center,
              style: textStyles.titleLarge.copyWith(
                fontWeight: FontWeight.w700,
                color: colors.textPrimary,
              ),
            ),
            SizedBox(height: AppSize.spaceSm),
            Text(
              language.expensesDeleteMessage,
              textAlign: TextAlign.center,
              style: textStyles.bodyMedium.copyWith(
                color: colors.textSecondary,
                height: 1.45,
              ),
            ),
            SizedBox(height: AppSize.space2xl),
            AppButton(
              label: language.expensesDeleteConfirm,
              color: colors.error,
              onPressed: () => Navigator.of(context).pop(true),
            ),
            SizedBox(height: AppSize.spaceSm),
            AppButton(
              label: language.commonCancel,
              outlined: true,
              onPressed: () => Navigator.of(context).pop(false),
            ),
          ],
        ),
      ),
    );
  }
}
