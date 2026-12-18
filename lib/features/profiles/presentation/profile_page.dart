import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:ek_shathe_mobile/core/widgets/curved_app_bar.dart';
import 'package:ek_shathe_mobile/core/widgets/member_avatar.dart';
import 'package:ek_shathe_mobile/features/profiles/data/models/profile_dto.dart';
import 'package:ek_shathe_mobile/features/profiles/presentation/riverpod/profile_providers.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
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

  @override
  Widget build(BuildContext context) {
    final profileAsync = _isOwn
        ? ref.watch(myProfileProvider)
        : ref.watch(userProfileProvider(widget.userId!));
    final actionBusy = ref.watch(profileActionControllerProvider).isLoading;

    final title = _isOwn
        ? context.language.profileMyTitle
        : context.language.profileTitle;

    final profile = profileAsync.value;
    if (profile != null) {
      // Cover photo runs under the status bar, so use light status icons.
      return AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.light,
        child: Scaffold(
          backgroundColor: context.color.surface,
          body: _ProfileBody(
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
          ),
        ),
      );
    }

    return CurvedAppBarScaffold(
      title: title,
      // Own profile is a bottom-nav tab; there is nothing to go back to.
      showBackButton: !_isOwn,
      body: profileAsync.when(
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
                  onPressed: () {
                    if (_isOwn) {
                      ref.invalidate(myProfileProvider);
                    } else {
                      ref.invalidate(userProfileProvider(widget.userId!));
                    }
                  },
                  child: Text(context.language.tripsRetry),
                ),
              ],
            ),
          ),
        ),
        // Handled above; only reached for a null payload.
        data: (_) => const SizedBox.shrink(),
      ),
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

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;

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
          padding: EdgeInsets.symmetric(horizontal: AppSize.spaceLg),
          child: Column(
            children: [
              Text(
                profile.name,
                textAlign: TextAlign.center,
                style: textStyles.headingSmall.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: AppSize.spaceXs),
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
        SizedBox(height: AppSize.spaceXl),
        // Profile details card
        Container(
          margin: EdgeInsets.symmetric(horizontal: AppSize.pagePadding.left),
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(16.r),
            boxShadow: [
              BoxShadow(
                color: colors.textPrimary.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            children: [
              if (isOwn && editingName) ...[
                Padding(
                  padding: EdgeInsets.all(AppSize.spaceMd),
                  child: Column(
                    children: [
                      TextField(
                        controller: nameController,
                        decoration: InputDecoration(
                          labelText: context.language.profileNameLabel,
                          prefixIcon: const Icon(Icons.person_outline),
                        ),
                        textInputAction: TextInputAction.done,
                        onSubmitted: (_) => onSaveName(),
                      ),
                      SizedBox(height: AppSize.spaceMd),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: actionBusy ? null : onCancelEdit,
                              child: Text(context.language.profileCancel),
                            ),
                          ),
                          SizedBox(width: AppSize.spaceSm),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: actionBusy ? null : onSaveName,
                              child: Text(context.language.profileSave),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ] else ...[
                _ProfileInfoTile(
                  icon: Icons.person_outline,
                  label: context.language.profileNameLabel,
                  value: profile.name,
                  trailing: isOwn
                      ? IconButton(
                          tooltip: context.language.profileEditName,
                          onPressed: actionBusy ? null : onEditName,
                          icon: Icon(
                            Icons.edit_outlined,
                            color: colors.primary,
                            size: 20.sp,
                          ),
                        )
                      : null,
                ),
              ],
              Divider(height: 1, indent: 56.sp),
              _ProfileInfoTile(
                icon: Icons.email_outlined,
                label: context.language.profileEmailLabel,
                value: profile.email,
              ),
              if (profile.createdAt != null) ...[
                Divider(height: 1, indent: 56.sp),
                _ProfileInfoTile(
                  icon: Icons.calendar_today_outlined,
                  label: context.language.profileMemberSinceLabel,
                  value: MaterialLocalizations.of(
                    context,
                  ).formatFullDate(profile.createdAt!.toLocal()),
                ),
              ],
            ],
          ),
        ),
        if (actionBusy) ...[
          SizedBox(height: AppSize.spaceLg),
          const Center(child: CircularProgressIndicator()),
        ],
        SizedBox(height: AppSize.spaceMd),
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppSize.pagePadding.left + AppSize.spaceSm,
          ),
          child: Text(
            context.language.profileEmailReadOnlyHint,
            style: textStyles.bodySmall.copyWith(color: colors.textSecondary),
            textAlign: TextAlign.center,
          ),
        ),
        SizedBox(height: AppSize.spaceLg),
      ],
    );
  }
}

/// Facebook-style header: a cover photo, a sheet that curves up over it,
/// and a large avatar overlapping both.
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

  static const _coverImageUrl =
      'https://miro.medium.com/v2/1*bZ-wbouQDCxKoLKRkGLcBQ.jpeg';

  /// Logical size passed to MemberAvatar (it applies `.sp` itself).
  static const double _avatarSize = 132;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final topPadding = MediaQuery.of(context).padding.top;
    final coverHeight = 190.h + topPadding;
    final ring = 5.r;
    final avatarDiameter = _avatarSize.sp + ring * 2;
    // Most of the avatar sits on the cover; the bottom ~30% dips into the
    // sheet, like the Facebook profile header.
    final avatarTop = coverHeight - avatarDiameter * 0.7;
    final sheetTop = coverHeight - 24.r;
    final totalHeight = avatarTop + avatarDiameter;
    final canPop = Navigator.of(context).canPop();

    return SizedBox(
      height: totalHeight,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Cover photo
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: coverHeight,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.network(
                  _coverImageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [colors.primary, colors.primaryContainer],
                      ),
                    ),
                  ),
                ),
                // Keep the status bar and back button readable.
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withValues(alpha: 0.45),
                        Colors.transparent,
                        Colors.black.withValues(alpha: 0.15),
                      ],
                      stops: const [0.0, 0.45, 1.0],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Sheet curving up over the bottom of the cover
          Positioned(
            top: sheetTop,
            left: 0,
            right: 0,
            bottom: 0,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
              ),
            ),
          ),

          // Back button
          if (canPop)
            Positioned(
              top: topPadding + 8.h,
              left: 12.w,
              child: _CircleIconButton(
                icon: Icons.arrow_back,
                tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                onTap: () => Navigator.of(context).maybePop(),
                background: Colors.black.withValues(alpha: 0.35),
                foreground: Colors.white,
              ),
            ),

          // Avatar with ring and camera badge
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
                      color: colors.surface,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.18),
                          blurRadius: 16,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: MemberAvatar(
                      name: profile.name,
                      imageUrl: profile.avatarUrl,
                      size: _avatarSize,
                    ),
                  ),
                  if (isOwn)
                    Positioned(
                      right: 4.r,
                      bottom: 6.r,
                      child: _CircleIconButton(
                        icon: Icons.photo_camera,
                        tooltip: context.language.profileChangePhoto,
                        onTap: actionBusy ? null : onChangePhoto,
                        background: colors.surfaceContainerHighest,
                        foreground: colors.textPrimary,
                        borderColor: colors.surface,
                        loading: actionBusy,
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

class _CircleIconButton extends StatelessWidget {
  const _CircleIconButton({
    required this.icon,
    required this.onTap,
    required this.background,
    required this.foreground,
    this.tooltip,
    this.borderColor,
    this.loading = false,
  });

  final IconData icon;
  final VoidCallback? onTap;
  final Color background;
  final Color foreground;
  final String? tooltip;
  final Color? borderColor;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    final size = 38.r;
    final button = Material(
      color: background,
      shape: CircleBorder(
        side: borderColor == null
            ? BorderSide.none
            : BorderSide(color: borderColor!, width: 3.r),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          width: size,
          height: size,
          child: Center(
            child: loading
                ? SizedBox(
                    width: 16.r,
                    height: 16.r,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: foreground,
                    ),
                  )
                : Icon(icon, color: foreground, size: 20.r),
          ),
        ),
      ),
    );
    return tooltip == null ? button : Tooltip(message: tooltip, child: button);
  }
}

/// A styled info tile for the profile card.
class _ProfileInfoTile extends StatelessWidget {
  const _ProfileInfoTile({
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

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSize.spaceMd,
        vertical: AppSize.spaceMd,
      ),
      child: Row(
        children: [
          Container(
            width: 40.sp,
            height: 40.sp,
            decoration: BoxDecoration(
              color: colors.primaryContainer,
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Icon(icon, color: colors.primary, size: 20.sp),
          ),
          SizedBox(width: AppSize.spaceMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: textStyles.bodySmall.copyWith(
                    color: colors.textSecondary,
                  ),
                ),
                SizedBox(height: 2.sp),
                Text(
                  value,
                  style: textStyles.bodyMedium.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}
