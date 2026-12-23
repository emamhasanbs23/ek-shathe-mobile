import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/theme/app_palette.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/surface_roles.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:ek_shathe_mobile/core/widgets/member_avatar.dart';
import 'package:ek_shathe_mobile/core/widgets/shimmer_loading.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/trip_invitation_dto.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/riverpod/trip_providers.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/widgets/detail_kit.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/widgets/invitation_widgets.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/widgets/trip_page_header.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/widgets/trip_search_field.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

/// Organizer-only picker: search users by name or email and invite them.
Future<void> showInviteUsersSheet(
  BuildContext context, {
  required int tripId,
  required int seatsLeft,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    backgroundColor: context.pageBackground,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
    ),
    builder: (_) => InviteUsersSheet(tripId: tripId, seatsLeft: seatsLeft),
  );
}

class InviteUsersSheet extends ConsumerStatefulWidget {
  const InviteUsersSheet({
    required this.tripId,
    required this.seatsLeft,
    super.key,
  });

  final int tripId;
  final int seatsLeft;

  @override
  ConsumerState<InviteUsersSheet> createState() => _InviteUsersSheetState();
}

/// Feedback line under the search field after an invite attempt.
typedef _Feedback = ({bool ok, String message});

class _InviteUsersSheetState extends ConsumerState<InviteUsersSheet> {
  String _query = '';
  int? _invitingUserId;
  _Feedback? _feedback;

  /// Invited during this sheet session; flips the row before the search
  /// result refreshes.
  final _invitedIds = <int>{};

  Future<void> _invite(InvitableUserDto user) async {
    setState(() {
      _invitingUserId = user.id;
      _feedback = null;
    });
    final ok = await ref
        .read(tripActionControllerProvider.notifier)
        .invite(tripId: widget.tripId, userId: user.id);
    if (!mounted) return;
    final failure = ref.read(tripActionControllerProvider).error;
    setState(() {
      _invitingUserId = null;
      if (ok) {
        _invitedIds.add(user.id);
        _feedback = (
          ok: true,
          message: context.language.tripsInviteSentToast(user.name),
        );
      } else {
        _feedback = (
          ok: false,
          message: failure is Failure
              ? failure.toMessage(context)
              : context.language.errorUnexpected,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;
    final language = context.language;
    final usersAsync = ref.watch(invitableUsersProvider(widget.tripId, _query));
    final keyboard = MediaQuery.viewInsetsOf(context).bottom;
    final canSearch = _query.trim().length >= 2;

    final Widget body;
    if (!canSearch) {
      body = _SheetMessage(
        icon: Icons.person_search_rounded,
        title: language.tripsInviteSearchPromptTitle,
        body: language.tripsInviteSearchPrompt,
      );
    } else {
      body = usersAsync.when(
        skipLoadingOnReload: true,
        loading: () => const _SkeletonList(),
        error: (error, _) => _SheetMessage(
          icon: Icons.cloud_off_rounded,
          title: language.errorTitle,
          body: error is Failure
              ? error.toMessage(context)
              : language.errorUnexpected,
          color: colors.error,
        ),
        data: (users) => users.isEmpty
            ? _SheetMessage(
                icon: Icons.search_off_rounded,
                title: language.tripsInviteNoResults,
                body: language.tripsInviteNoResultsBody,
              )
            : ListView.separated(
                padding: EdgeInsets.only(bottom: AppSize.spaceLg),
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                itemCount: users.length,
                separatorBuilder: (_, _) => SizedBox(height: AppSize.spaceSm),
                itemBuilder: (context, index) {
                  final user = users[index];
                  return _InvitableUserTile(
                    user: user,
                    invited:
                        user.invitationStatus == 'PENDING' ||
                        _invitedIds.contains(user.id),
                    busy: _invitingUserId == user.id,
                    disabled: _invitingUserId != null,
                    onInvite: () => _invite(user),
                  );
                },
              ),
      );
    }

    final feedback = _feedback;

    return Padding(
      padding: EdgeInsets.only(bottom: keyboard),
      child: SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.82,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: tripPageGutter),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          language.tripsInviteTitle,
                          style: textStyles.headlineSmall.copyWith(
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.4,
                            color: context.brandAccent,
                          ),
                        ),
                        SizedBox(height: 2.r),
                        Row(
                          children: [
                            Icon(
                              Icons.event_seat_rounded,
                              size: 14.r,
                              color: AppPalette.accent,
                            ),
                            SizedBox(width: 4.r),
                            Text(
                              language.tripsInvitationSeats(widget.seatsLeft),
                              style: textStyles.bodySmall.copyWith(
                                color: colors.textSecondary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SquareIconButton(
                    icon: Icons.close_rounded,
                    tooltip: language.commonClose,
                    size: 40.r,
                    onPressed: () => Navigator.of(context).maybePop(),
                  ),
                ],
              ),
              SizedBox(height: AppSize.spaceLg),
              TripSearchField(
                hintText: language.tripsInviteSearchHint,
                onChanged: (value) => setState(() {
                  _query = value;
                  _feedback = null;
                }),
              ),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: feedback == null
                    ? const SizedBox.shrink()
                    : Padding(
                        key: ValueKey(feedback),
                        padding: EdgeInsets.only(top: AppSize.spaceSm),
                        child: DetailBanner(
                          icon: feedback.ok
                              ? Icons.check_circle_rounded
                              : Icons.error_outline_rounded,
                          message: feedback.message,
                          color: feedback.ok ? colors.success : colors.error,
                        ),
                      ),
              ),
              SizedBox(height: AppSize.spaceMd),
              Expanded(child: body),
            ],
          ),
        ),
      ),
    );
  }
}

/// Centered icon + title + hint for the prompt, empty and error states.
class _SheetMessage extends StatelessWidget {
  const _SheetMessage({
    required this.icon,
    required this.title,
    required this.body,
    this.color,
  });

  final IconData icon;
  final String title;
  final String body;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;
    final tint = color ?? AppPalette.accent;

    return SingleChildScrollView(
      padding: EdgeInsets.only(top: AppSize.space3xl),
      child: Column(
        children: [
          Container(
            width: 72.r,
            height: 72.r,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: tint.withValues(alpha: context.isDarkMode ? 0.2 : 0.1),
            ),
            child: Icon(icon, size: 34.r, color: tint),
          ),
          SizedBox(height: AppSize.spaceLg),
          Text(
            title,
            textAlign: TextAlign.center,
            style: textStyles.titleMedium.copyWith(
              fontWeight: FontWeight.w700,
              color: colors.textPrimary,
            ),
          ),
          SizedBox(height: AppSize.spaceXs),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSize.space2xl),
            child: Text(
              body,
              textAlign: TextAlign.center,
              style: textStyles.bodyMedium.copyWith(
                color: colors.textSecondary,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SkeletonList extends StatelessWidget {
  const _SkeletonList();

  @override
  Widget build(BuildContext context) {
    final block = context.color.surfaceContainerHigh;
    return ShimmerLoading(
      child: Column(
        children: [
          for (var i = 0; i < 4; i++) ...[
            if (i > 0) SizedBox(height: AppSize.spaceSm),
            Container(
              height: 64.r,
              padding: EdgeInsets.all(AppSize.spaceMd),
              decoration: BoxDecoration(
                color: context.raisedSurface,
                borderRadius: BorderRadius.circular(18.r),
              ),
              child: Row(
                children: [
                  CircleAvatar(radius: 20.r, backgroundColor: block),
                  SizedBox(width: AppSize.spaceMd),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(width: 120.r, height: 10.r, color: block),
                        SizedBox(height: 6.r),
                        Container(width: 80.r, height: 8.r, color: block),
                      ],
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

class _InvitableUserTile extends StatelessWidget {
  const _InvitableUserTile({
    required this.user,
    required this.invited,
    required this.busy,
    required this.disabled,
    required this.onInvite,
  });

  final InvitableUserDto user;
  final bool invited;
  final bool busy;
  final bool disabled;
  final VoidCallback onInvite;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;
    final language = context.language;
    final email = user.emailMasked?.trim() ?? '';

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSize.spaceMd,
        vertical: AppSize.spaceSm + 2.r,
      ),
      decoration: BoxDecoration(
        color: context.raisedSurface,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(
          color: invited
              ? colors.success.withValues(alpha: 0.35)
              : colors.outlineVariant.withValues(alpha: 0.4),
        ),
      ),
      child: Row(
        children: [
          MemberAvatar(name: user.name, imageUrl: user.avatarUrl, size: 42.r),
          SizedBox(width: AppSize.spaceMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textStyles.titleSmall.copyWith(
                    fontWeight: FontWeight.w600,
                    color: colors.textPrimary,
                  ),
                ),
                if (email.isNotEmpty)
                  Text(
                    email,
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
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            child: invited
                ? DetailPill(
                    key: const ValueKey('invited'),
                    label: language.tripsInvitePending,
                    icon: Icons.check_rounded,
                    color: colors.success,
                  )
                : CompactPillButton(
                    key: const ValueKey('invite'),
                    label: language.tripsInviteSend,
                    icon: Icons.person_add_alt_1_rounded,
                    color: AppPalette.accent,
                    filled: true,
                    busy: busy,
                    onPressed: disabled ? null : onInvite,
                  ),
          ),
        ],
      ),
    );
  }
}
