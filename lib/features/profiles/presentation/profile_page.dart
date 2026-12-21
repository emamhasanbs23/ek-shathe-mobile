import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/router/app_routes.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/surface_roles.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:ek_shathe_mobile/core/widgets/app_button.dart';
import 'package:ek_shathe_mobile/core/widgets/member_avatar.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/riverpod/auth_providers.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/widgets/logout_confirm_dialog.dart';
import 'package:ek_shathe_mobile/features/profiles/data/models/profile_dto.dart';
import 'package:ek_shathe_mobile/features/profiles/presentation/riverpod/profile_providers.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/widgets/trip_page_header.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

class ProfilePage extends ConsumerStatefulWidget {
  const ProfilePage({this.userId, super.key});

  /// When null, shows the signed-in user's editable profile.
  final int? userId;

  @override
  ConsumerState<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends ConsumerState<ProfilePage> {
  final _nameController = TextEditingController();
  var _editingName = false;

  bool get _isOwn => widget.userId == null;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _pickAndUploadAvatar() async {
    final picker = ImagePicker();
    final file = await picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1024,
      maxHeight: 1024,
      imageQuality: 85,
    );
    if (file == null) return;

    final bytes = await file.readAsBytes();
    final path = file.path.toLowerCase();
    final contentType = path.endsWith('.png')
        ? 'image/png'
        : path.endsWith('.webp')
        ? 'image/webp'
        : 'image/jpeg';

    final updated = await ref
        .read(profileActionControllerProvider.notifier)
        .uploadAvatar(bytes: bytes, contentType: contentType);
    if (!mounted) return;
    if (updated == null) {
      final err = ref.read(profileActionControllerProvider);
      final message = err.hasError && err.error is Failure
          ? (err.error! as Failure).toMessage(context)
          : context.language.profileAvatarUploadFailed;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.language.profileAvatarUpdated)),
    );
  }

  Future<void> _saveName() async {
    final name = _nameController.text.trim();
    if (name.length < 2) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.language.profileNameTooShort)),
      );
      return;
    }
    final updated = await ref
        .read(profileActionControllerProvider.notifier)
        .updateName(name);
    if (!mounted) return;
    if (updated == null) {
      final err = ref.read(profileActionControllerProvider);
      final message = err.hasError && err.error is Failure
          ? (err.error! as Failure).toMessage(context)
          : context.language.errorUnexpected;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
      return;
    }
    setState(() => _editingName = false);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.language.profileNameUpdated)),
    );
  }

  Future<void> _logout() async {
    if (!await showLogoutConfirmDialog(context) || !mounted) return;
    await ref.read(logoutControllerProvider)();
    if (mounted) context.go(AppRoutePaths.login);
  }

  @override
  Widget build(BuildContext context) {
    final profileAsync = _isOwn
        ? ref.watch(myProfileProvider)
        : ref.watch(userProfileProvider(widget.userId!));
    final actionBusy = ref.watch(profileActionControllerProvider).isLoading;
    final profile = profileAsync.value;

    final Widget body;
    if (profile != null) {
      body = _ProfileBody(
        profile: profile,
        isOwn: _isOwn,
        editingName: _editingName,
        nameController: _nameController,
        actionBusy: actionBusy,
        onEditName: () {
          _nameController.text = profile.name;
          setState(() => _editingName = true);
        },
        onCancelEdit: () => setState(() => _editingName = false),
        onSaveName: _saveName,
        onChangePhoto: _pickAndUploadAvatar,
        onLogout: _logout,
      );
    } else if (profileAsync.hasError) {
      final error = profileAsync.error;
      body = _ProfileMessage(
        message: error is Failure
            ? error.toMessage(context)
            : context.language.errorUnexpected,
        onRetry: () {
          if (_isOwn) {
            ref.invalidate(myProfileProvider);
          } else {
            ref.invalidate(userProfileProvider(widget.userId!));
          }
        },
      );
    } else {
      body = const Center(child: CircularProgressIndicator());
    }

    return AnnotatedRegion<SystemUiOverlayStyle>(
      // Light status icons over the dark photo cover.
      value: SystemUiOverlayStyle.light,
      child: Scaffold(backgroundColor: context.pageBackground, body: body),
    );
  }
}

class _ProfileMessage extends StatelessWidget {
  const _ProfileMessage({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final canPop = Navigator.of(context).canPop();
    return Stack(
      children: [
        Center(
          child: Padding(
            padding: AppSize.pagePadding,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(message, textAlign: TextAlign.center),
                SizedBox(height: AppSize.spaceMd),
                AppButton(
                  label: context.language.tripsRetry,
                  expand: false,
                  onPressed: onRetry,
                ),
              ],
            ),
          ),
        ),
        if (canPop)
          Positioned(
            top: MediaQuery.paddingOf(context).top + AppSize.spaceMd,
            left: tripPageGutter,
            child: SquareIconButton(
              icon: Icons.arrow_back_ios_new_rounded,
              tooltip: MaterialLocalizations.of(context).backButtonTooltip,
              size: 40.r,
              onPressed: () => Navigator.of(context).maybePop(),
            ),
          ),
      ],
    );
  }
}

class _ProfileBody extends StatelessWidget {
  const _ProfileBody({
    required this.profile,
    required this.isOwn,
    required this.editingName,
    required this.nameController,
    required this.actionBusy,
    required this.onEditName,
    required this.onCancelEdit,
    required this.onSaveName,
    required this.onChangePhoto,
    required this.onLogout,
  });

  final ProfileDto profile;
  final bool isOwn;
  final bool editingName;
  final TextEditingController nameController;
  final bool actionBusy;
  final VoidCallback onEditName;
  final VoidCallback onCancelEdit;
  final VoidCallback onSaveName;
  final VoidCallback onChangePhoto;
  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;
    final language = context.language;
    final locale = Localizations.localeOf(context).toString();
    final divider = Divider(
      height: 1,
      thickness: 1,
      indent: 64.w,
      color: colors.outlineVariant.withValues(alpha: 0.35),
    );

    return ListView(
      padding: EdgeInsets.zero,
      children: [
        _ProfileCoverHeader(
          profile: profile,
          isOwn: isOwn,
          actionBusy: actionBusy,
          onChangePhoto: onChangePhoto,
        ),
        SizedBox(height: AppSize.spaceMd),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: tripPageGutter),
          child: Column(
            children: [
              Text(
                profile.name,
                textAlign: TextAlign.center,
                style: textStyles.titleLarge.copyWith(
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.3,
                  color: context.brandAccent,
                ),
              ),
              SizedBox(height: AppSize.spaceXxs),
              Text(
                profile.email,
                textAlign: TextAlign.center,
                style: textStyles.bodyMedium.copyWith(
                  color: colors.textSecondary,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: AppSize.spaceSm),
        _SectionLabel(language.profileAccountSection),
        _RaisedCard(
          child: Column(
            children: [
              if (isOwn && editingName)
                Padding(
                  padding: EdgeInsets.all(AppSize.spaceMd),
                  child: Column(
                    children: [
                      TextField(
                        controller: nameController,
                        autofocus: true,
                        decoration: InputDecoration(
                          labelText: language.profileNameLabel,
                          prefixIcon: Padding(
                            padding: EdgeInsets.only(
                              left: AppSize.spaceMd,
                              right: AppSize.spaceSm,
                            ),
                            child: const Icon(Icons.person_outline),
                          ),
                        ),
                        textInputAction: TextInputAction.done,
                        onSubmitted: (_) => onSaveName(),
                      ),
                      SizedBox(height: AppSize.spaceMd),
                      Row(
                        children: [
                          Expanded(
                            child: AppButton(
                              label: language.profileCancel,
                              outlined: true,
                              onPressed: actionBusy ? null : onCancelEdit,
                            ),
                          ),
                          SizedBox(width: AppSize.spaceSm),
                          Expanded(
                            child: AppButton(
                              label: language.profileSave,
                              busy: actionBusy,
                              onPressed: onSaveName,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                )
              else
                _InfoRow(
                  icon: Icons.person_outline_rounded,
                  label: language.profileNameLabel,
                  value: profile.name,
                  trailing: isOwn
                      ? TextButton(
                          onPressed: actionBusy ? null : onEditName,
                          style: TextButton.styleFrom(
                            foregroundColor: context.brandAccent,
                            minimumSize: Size(48.w, 40.h),
                            textStyle: textStyles.labelLarge.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          child: Text(language.profileEdit),
                        )
                      : null,
                ),
              divider,
              _InfoRow(
                icon: Icons.mail_outline_rounded,
                label: isOwn
                    ? language.profileEmailVisibleLabel
                    : language.profileEmailLabel,
                value: profile.email,
                trailing: isOwn
                    ? Padding(
                        padding: EdgeInsets.only(right: 12.w),
                        child: Icon(
                          Icons.lock_outline_rounded,
                          size: 18.sp,
                          color: colors.textTertiary,
                        ),
                      )
                    : null,
              ),
              if (profile.createdAt != null) ...[
                divider,
                _InfoRow(
                  icon: Icons.calendar_today_outlined,
                  label: language.profileMemberSinceLabel,
                  value: DateFormat.yMMMd(
                    locale,
                  ).format(profile.createdAt!.toLocal()),
                ),
              ],
            ],
          ),
        ),
        if (isOwn) ...[
          SizedBox(height: AppSize.spaceMd),
          _RaisedCard(
            child: InkWell(
              onTap: onLogout,
              child: Padding(
                padding: EdgeInsets.all(AppSize.spaceMd),
                child: Row(
                  children: [
                    _IconTile(
                      icon: Icons.logout_rounded,
                      fg: colors.error,
                      bg: colors.error.withValues(
                        alpha: context.isDarkMode ? 0.2 : 0.1,
                      ),
                    ),
                    SizedBox(width: AppSize.spaceMd),
                    Text(
                      language.profileLogOut,
                      style: textStyles.bodyLarge.copyWith(
                        color: colors.error,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
        // Includes the bottom nav's height on the Profile tab (extendBody).
        SizedBox(
          height: MediaQuery.paddingOf(context).bottom + AppSize.spaceLg,
        ),
      ],
    );
  }
}

/// Cover block with rounded bottom corners and a large avatar overlapping
/// its lower edge.
class _ProfileCoverHeader extends StatelessWidget {
  const _ProfileCoverHeader({
    required this.profile,
    required this.isOwn,
    required this.actionBusy,
    required this.onChangePhoto,
  });

  final ProfileDto profile;
  final bool isOwn;
  final bool actionBusy;
  final VoidCallback onChangePhoto;

  /// Logical size passed to MemberAvatar (it applies `.sp` itself).
  static const double _avatarSize = 100;

  static const _coverImageUrl =
      'https://static.vecteezy.com/system/resources/thumbnails/022/408/364/small/generative-ai-illustration-of-interdimensional-traveler-admiring-orange-sunset-photo.jpg';

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final topPadding = MediaQuery.paddingOf(context).top;
    final coverHeight = 130.h + topPadding;
    final ring = 4.r;
    final avatarDiameter = _avatarSize.sp + ring * 2;
    // The avatar's upper half sits on the cover.
    final avatarTop = coverHeight - avatarDiameter * 0.5;
    final canPop = Navigator.of(context).canPop();
    // Soft sage cover, as in the design; muted in dark mode.
    const sage = Color(0xFFCFDACB);
    final coverColor = context.isDarkMode
        ? Color.lerp(sage, colors.surfaceContainerHighest, 0.8)!
        : sage;

    return SizedBox(
      height: avatarTop + avatarDiameter,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: coverHeight,
            child: ClipRRect(
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(AppSize.radius),
              ),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ColoredBox(color: coverColor),
                  Image.network(
                    _coverImageUrl,
                    fit: BoxFit.cover,
                    // Fade in over the sage fallback; keep it on error.
                    frameBuilder: (context, child, frame, sync) =>
                        AnimatedOpacity(
                          opacity: sync || frame != null ? 1 : 0,
                          duration: const Duration(milliseconds: 250),
                          child: child,
                        ),
                    errorBuilder: (_, _, _) => const SizedBox.shrink(),
                  ),
                  // Black overlay so the status bar and back button read.
                  ColoredBox(color: Colors.black.withValues(alpha: 0.45)),
                ],
              ),
            ),
          ),
          if (canPop)
            Positioned(
              top: topPadding + AppSize.spaceMd,
              left: tripPageGutter,
              child: SquareIconButton(
                icon: Icons.arrow_back_ios_new_rounded,
                tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                size: 40.r,
                onPressed: () => Navigator.of(context).maybePop(),
              ),
            ),
          Positioned(
            top: avatarTop,
            left: 0,
            right: 0,
            child: Center(
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    padding: EdgeInsets.all(ring),
                    decoration: BoxDecoration(
                      color: context.pageBackground,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.12),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: MemberAvatar(
                      name: profile.name,
                      imageUrl: profile.avatarUrl,
                      size: _avatarSize,
                      backgroundColor: context.brandAccent,
                      foregroundColor: context.onBrandAccent,
                    ),
                  ),
                  if (isOwn)
                    Positioned(
                      right: 0,
                      bottom: 2.r,
                      child: _CameraButton(
                        busy: actionBusy,
                        onTap: actionBusy ? null : onChangePhoto,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CameraButton extends StatelessWidget {
  const _CameraButton({required this.busy, required this.onTap});

  final bool busy;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final size = 30.r;
    final fg = context.onBrandAccent;

    return Tooltip(
      message: context.language.profileChangePhoto,
      child: Material(
        color: context.brandAccent,
        shape: CircleBorder(
          side: BorderSide(color: context.pageBackground, width: 2.r),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: SizedBox.square(
            dimension: size,
            child: Center(
              child: busy
                  ? SizedBox.square(
                      dimension: 14.r,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: fg,
                      ),
                    )
                  : Icon(Icons.photo_camera_outlined, color: fg, size: 15.r),
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        tripPageGutter,
        AppSize.spaceSm,
        tripPageGutter,
        AppSize.spaceSm,
      ),
      child: Text(
        label.toUpperCase(),
        style: context.textStyle.labelMedium.copyWith(
          color: context.color.textSecondary,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.8,
        ),
      ),
    );
  }
}

class _RaisedCard extends StatelessWidget {
  const _RaisedCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppSize.radius);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: tripPageGutter),
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: radius,
          boxShadow: [
            BoxShadow(
              color: context.color.shadow.withValues(
                alpha: context.isDarkMode ? 0.3 : 0.05,
              ),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Material(
          color: context.raisedSurface,
          shape: RoundedRectangleBorder(
            borderRadius: radius,
            side: BorderSide(
              color: context.color.outlineVariant.withValues(alpha: 0.4),
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: child,
        ),
      ),
    );
  }
}

class _IconTile extends StatelessWidget {
  const _IconTile({required this.icon, required this.fg, required this.bg});

  final IconData icon;
  final Color fg;
  final Color bg;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40.r,
      height: 40.r,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppSize.radius),
      ),
      child: Icon(icon, color: fg, size: 20.sp),
    );
  }
}

/// Icon tile, small label above a bold value, optional trailing action.
class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
    this.trailing,
  });

  final IconData icon;
  final String label;
  final String value;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;
    final accent = context.brandAccent;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSize.spaceMd,
        AppSize.spaceMd,
        AppSize.spaceXs,
        AppSize.spaceMd,
      ),
      child: Row(
        children: [
          _IconTile(
            icon: icon,
            fg: accent,
            bg: accent.withValues(alpha: context.isDarkMode ? 0.16 : 0.08),
          ),
          SizedBox(width: AppSize.spaceMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textStyles.bodySmall.copyWith(
                    color: colors.textSecondary,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textStyles.bodyLarge.copyWith(
                    color: colors.textPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          ?trailing,
          if (trailing == null) SizedBox(width: 12.w),
        ],
      ),
    );
  }
}
