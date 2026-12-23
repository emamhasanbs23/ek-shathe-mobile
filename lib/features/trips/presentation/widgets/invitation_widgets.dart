import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/router/app_routes.dart';
import 'package:ek_shathe_mobile/core/theme/app_palette.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/surface_roles.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:ek_shathe_mobile/core/widgets/app_button.dart';
import 'package:ek_shathe_mobile/core/widgets/member_avatar.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/trip_invitation_dto.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/user_display_name.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/widgets/detail_kit.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

/// Invitation UI for the trip detail screen: the invitee's hero card, the
/// organizer's "Invited" list, and the confirm dialog both of them use.

/// "Invited 2h ago", "Invited Mar 4" (empty when [sentAt] is unknown).
String invitedAgoLabel(
  BuildContext context,
  DateTime? sentAt, {
  DateTime? now,
}) {
  if (sentAt == null) return '';
  final language = context.language;
  final diff = (now ?? DateTime.now()).difference(sentAt);
  if (diff.inMinutes < 1) return language.tripsInviteSentJustNow;
  if (diff.inMinutes < 60) {
    return language.tripsInviteSentMinutes(diff.inMinutes);
  }
  if (diff.inHours < 24) return language.tripsInviteSentHours(diff.inHours);
  if (diff.inDays < 7) return language.tripsInviteSentDays(diff.inDays);
  return language.tripsInviteSentOn(DateFormat.MMMd().format(sentAt.toLocal()));
}

/// Centered confirm dialog for invitation decisions (decline, withdraw).
/// Resolves to `true` only when the user taps confirm.
Future<bool> showInvitationConfirmDialog(
  BuildContext context, {
  required IconData icon,
  required String title,
  required String body,
  required String confirmLabel,
  required Color color,
}) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (_) => _InvitationConfirmDialog(
      icon: icon,
      title: title,
      body: body,
      confirmLabel: confirmLabel,
      color: color,
    ),
  );
  return confirmed ?? false;
}

class _InvitationConfirmDialog extends StatelessWidget {
  const _InvitationConfirmDialog({
    required this.icon,
    required this.title,
    required this.body,
    required this.confirmLabel,
    required this.color,
  });

  final IconData icon;
  final String title;
  final String body;
  final String confirmLabel;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;

    return Dialog(
      backgroundColor: colors.surface,
      surfaceTintColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(horizontal: AppSize.space2xl),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24.r)),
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
              width: 64.r,
              height: 64.r,
              decoration: BoxDecoration(
                color: color.withValues(
                  alpha: context.isDarkMode ? 0.22 : 0.12,
                ),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 30.r, color: color),
            ),
            SizedBox(height: AppSize.spaceLg),
            Text(
              title,
              textAlign: TextAlign.center,
              style: textStyles.titleLarge.copyWith(
                fontWeight: FontWeight.w700,
                color: colors.textPrimary,
              ),
            ),
            SizedBox(height: AppSize.spaceSm),
            Text(
              body,
              textAlign: TextAlign.center,
              style: textStyles.bodyMedium.copyWith(
                color: colors.textSecondary,
                height: 1.45,
              ),
            ),
            SizedBox(height: AppSize.space2xl),
            AppButton(
              label: confirmLabel,
              color: color,
              onPressed: () => Navigator.of(context).pop(true),
            ),
            SizedBox(height: AppSize.spaceSm),
            AppButton(
              label: MaterialLocalizations.of(context).cancelButtonLabel,
              outlined: true,
              onPressed: () => Navigator.of(context).pop(false),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Invitee: invitation card
// ─────────────────────────────────────────────────────────────────────────────

/// Compact card shown to an invited non-member: who invited them, when, and
/// Accept / Decline. Trip details are already on the page above it.
/// Accept is hidden (with a note) when the trip is full or no longer open;
/// Decline always stays so the invitation can be answered.
class InvitationCard extends StatefulWidget {
  const InvitationCard({
    super.key,
    required this.invitation,
    required this.inviterName,
    required this.seatsLeft,
    required this.tripOpen,
    required this.actionBusy,
    required this.onAccept,
    required this.onDecline,
    this.inviterAvatarUrl,
  });

  final TripInvitationDto invitation;
  final String inviterName;
  final String? inviterAvatarUrl;
  final int seatsLeft;
  final bool tripOpen;
  final bool actionBusy;
  final Future<void> Function() onAccept;
  final Future<void> Function() onDecline;

  @override
  State<InvitationCard> createState() => _InvitationCardState();
}

enum _CardAction { accept, decline }

class _InvitationCardState extends State<InvitationCard> {
  _CardAction? _running;

  Future<void> _run(_CardAction action, Future<void> Function() fn) async {
    setState(() => _running = action);
    try {
      await fn();
    } finally {
      if (mounted) setState(() => _running = null);
    }
  }

  Future<void> _decline() async {
    final language = context.language;
    final confirmed = await showInvitationConfirmDialog(
      context,
      icon: Icons.person_off_outlined,
      title: language.tripsInvitationDeclineTitle,
      body: language.tripsInvitationDeclineBody,
      confirmLabel: language.tripsInvitationDecline,
      color: context.color.error,
    );
    if (!confirmed || !mounted) return;
    await _run(_CardAction.decline, widget.onDecline);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;
    final language = context.language;
    final canAccept = widget.tripOpen && widget.seatsLeft > 0;
    final blockedNote = !widget.tripOpen
        ? language.tripsInvitationClosedNote
        : !canAccept
        ? language.tripsInvitationFullNote
        : null;
    final sent = invitedAgoLabel(context, widget.invitation.createdAt);
    final busy = widget.actionBusy || _running != null;

    return GroupCard(
      padding: EdgeInsets.all(AppSize.spaceLg),
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                MemberAvatar(
                  name: widget.inviterName,
                  imageUrl: widget.inviterAvatarUrl,
                  size: 40.r,
                ),
                SizedBox(width: AppSize.spaceMd),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        language.tripsInvitationFrom(widget.inviterName),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: textStyles.titleSmall.copyWith(
                          fontWeight: FontWeight.w700,
                          color: colors.textPrimary,
                        ),
                      ),
                      if (sent.isNotEmpty)
                        Text(
                          sent,
                          style: textStyles.bodySmall.copyWith(
                            color: colors.textSecondary,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
            if (blockedNote != null) ...[
              SizedBox(height: AppSize.spaceMd),
              DetailBanner(
                icon: Icons.info_outline_rounded,
                message: blockedNote,
                color: colors.textSecondary,
              ),
            ],
            SizedBox(height: AppSize.spaceMd),
            Row(
              children: [
                if (canAccept) ...[
                  Expanded(
                    child: AppButton(
                      label: language.tripsInvitationAccept,
                      color: colors.success,
                      compact: true,
                      busy: _running == _CardAction.accept,
                      onPressed: busy
                          ? null
                          : () => _run(_CardAction.accept, widget.onAccept),
                    ),
                  ),
                  SizedBox(width: AppSize.spaceSm),
                ],
                Expanded(
                  child: AppButton(
                    label: language.tripsInvitationDecline,
                    outlined: true,
                    busy: _running == _CardAction.decline,
                    compact: true,
                    onPressed: busy ? null : _decline,
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Organizer: "Invited" section
// ─────────────────────────────────────────────────────────────────────────────

/// Organizer view of an open trip: people waiting on an invitation, each
/// with a withdraw action, plus the button that opens the invite picker.
class InvitedPeopleSection extends StatelessWidget {
  const InvitedPeopleSection({
    super.key,
    required this.invitations,
    required this.seatsLeft,
    required this.actionBusy,
    required this.onInvite,
    required this.onWithdraw,
  });

  final List<TripInvitationDto> invitations;
  final int seatsLeft;
  final bool actionBusy;
  final VoidCallback onInvite;
  final Future<void> Function(TripInvitationDto invitation) onWithdraw;

  Future<void> _confirmWithdraw(
    BuildContext context,
    TripInvitationDto invitation,
  ) async {
    final language = context.language;
    final name = userDisplayName(
      invitation.invitedUserId,
      userName: invitation.userName,
    );
    final confirmed = await showInvitationConfirmDialog(
      context,
      icon: Icons.cancel_schedule_send_outlined,
      title: language.tripsInviteWithdrawTitle,
      body: language.tripsInviteWithdrawBody(name),
      confirmLabel: language.tripsInviteWithdraw,
      color: context.color.error,
    );
    if (confirmed) await onWithdraw(invitation);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;
    final language = context.language;
    final full = seatsLeft <= 0;

    return GroupCard(
      dividerIndent: AppSize.spaceLg,
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(
            AppSize.spaceLg,
            AppSize.spaceMd,
            AppSize.spaceLg,
            AppSize.spaceMd,
          ),
          child: Row(
            children: [
              TintedIcon(
                icon: Icons.forward_to_inbox_rounded,
                color: AppPalette.accent,
                size: 36.r,
              ),
              SizedBox(width: AppSize.spaceMd),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      language.tripsInvitedSectionTitle,
                      style: textStyles.titleSmall.copyWith(
                        fontWeight: FontWeight.w700,
                        color: colors.textPrimary,
                      ),
                    ),
                    Text(
                      language.tripsInvitedSectionSubtitle,
                      style: textStyles.bodySmall.copyWith(
                        color: colors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              if (invitations.isNotEmpty)
                DetailPill(
                  label: '${invitations.length}',
                  color: AppPalette.accent,
                ),
            ],
          ),
        ),
        if (invitations.isEmpty)
          const _InvitedEmpty()
        else
          for (final invitation in invitations)
            _InvitedRow(
              invitation: invitation,
              actionBusy: actionBusy,
              onWithdraw: () => _confirmWithdraw(context, invitation),
            ),
        Padding(
          padding: EdgeInsets.all(AppSize.spaceLg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _InviteButton(
                label: language.tripsInviteAction,
                onPressed: actionBusy || full ? null : onInvite,
              ),
              SizedBox(height: AppSize.spaceSm),
              Text(
                full
                    ? language.tripsInviteFull
                    : language.tripsInvitationSeats(seatsLeft),
                textAlign: TextAlign.center,
                style: textStyles.bodySmall.copyWith(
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

class _InvitedEmpty extends StatelessWidget {
  const _InvitedEmpty();

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;
    final language = context.language;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSize.spaceLg,
        vertical: AppSize.spaceLg,
      ),
      child: Row(
        children: [
          Container(
            width: 44.r,
            height: 44.r,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: context.pageBackground,
              border: Border.all(color: colors.outlineVariant),
            ),
            child: Icon(
              Icons.person_add_alt_1_rounded,
              size: 20.r,
              color: colors.textTertiary,
            ),
          ),
          SizedBox(width: AppSize.spaceMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  language.tripsInvitedEmptyTitle,
                  style: textStyles.titleSmall.copyWith(
                    fontWeight: FontWeight.w600,
                    color: colors.textPrimary,
                  ),
                ),
                SizedBox(height: 2.r),
                Text(
                  language.tripsInvitedEmptyBody,
                  style: textStyles.bodySmall.copyWith(
                    color: colors.textSecondary,
                    height: 1.35,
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

class _InvitedRow extends StatelessWidget {
  const _InvitedRow({
    required this.invitation,
    required this.actionBusy,
    required this.onWithdraw,
  });

  final TripInvitationDto invitation;
  final bool actionBusy;
  final VoidCallback onWithdraw;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;
    final language = context.language;
    final name = userDisplayName(
      invitation.invitedUserId,
      userName: invitation.userName,
    );
    final sent = invitedAgoLabel(context, invitation.createdAt);

    return InkWell(
      onTap: () =>
          context.push(AppRoutePaths.userProfilePath(invitation.invitedUserId)),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppSize.spaceLg,
          vertical: AppSize.spaceMd,
        ),
        child: Row(
          children: [
            SizedBox(
              width: 40.r,
              height: 40.r,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  MemberAvatar(
                    name: name,
                    imageUrl: invitation.avatarUrl,
                    size: 40.r,
                  ),
                  Positioned(
                    right: -2.r,
                    bottom: -2.r,
                    child: Container(
                      width: 18.r,
                      height: 18.r,
                      decoration: BoxDecoration(
                        color: AppPalette.accent,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: context.raisedSurface,
                          width: 2.r,
                        ),
                      ),
                      child: Icon(
                        Icons.schedule_rounded,
                        size: 10.r,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: AppSize.spaceMd),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textStyles.titleSmall.copyWith(
                      fontWeight: FontWeight.w600,
                      color: colors.textPrimary,
                    ),
                  ),
                  if (sent.isNotEmpty)
                    Text(
                      sent,
                      style: textStyles.bodySmall.copyWith(
                        color: colors.textSecondary,
                      ),
                    ),
                ],
              ),
            ),
            SizedBox(width: AppSize.spaceSm),
            CompactPillButton(
              label: language.tripsInviteWithdraw,
              tooltip: language.tripsInviteCancel,
              color: colors.error,
              onPressed: actionBusy ? null : onWithdraw,
            ),
          ],
        ),
      ),
    );
  }
}

/// Full-width brand button with a leading "add person" icon.
class _InviteButton extends StatelessWidget {
  const _InviteButton({required this.label, required this.onPressed});

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final bg = context.brandAccent;
    final fg = context.onBrandAccent;
    return SizedBox(
      height: AppSize.buttonHeight,
      child: FilledButton.icon(
        onPressed: onPressed,
        icon: Icon(Icons.person_add_alt_1_rounded, size: 18.r),
        label: Text(
          label,
          style: context.textStyle.labelLarge.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        style: FilledButton.styleFrom(
          backgroundColor: bg,
          foregroundColor: fg,
          disabledBackgroundColor: bg.withValues(alpha: 0.35),
          disabledForegroundColor: fg.withValues(alpha: 0.8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSize.radius),
          ),
        ),
      ),
    );
  }
}

/// Small rounded text button used for row actions ("Withdraw", "Invite").
class CompactPillButton extends StatelessWidget {
  const CompactPillButton({
    super.key,
    required this.label,
    required this.color,
    required this.onPressed,
    this.icon,
    this.filled = false,
    this.busy = false,
    this.tooltip,
  });

  final String label;
  final Color color;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool filled;
  final bool busy;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final fg = filled ? Colors.white : color;
    final enabled = onPressed != null && !busy;
    final button = Material(
      color: filled
          ? color.withValues(alpha: enabled || busy ? 1 : 0.4)
          : color.withValues(alpha: context.isDarkMode ? 0.18 : 0.1),
      shape: const StadiumBorder(),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: enabled ? onPressed : null,
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: 34.r, minWidth: 64.r),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.r),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (busy)
                  SizedBox.square(
                    dimension: 14.r,
                    child: CircularProgressIndicator(strokeWidth: 2, color: fg),
                  )
                else ...[
                  if (icon != null) ...[
                    Icon(icon, size: 15.r, color: fg),
                    SizedBox(width: 4.r),
                  ],
                  Text(
                    label,
                    style: context.textStyle.labelMedium.copyWith(
                      color: enabled ? fg : fg.withValues(alpha: 0.6),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
    return tooltip == null ? button : Tooltip(message: tooltip, child: button);
  }
}
