import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/router/app_routes.dart';
import 'package:ek_shathe_mobile/core/theme/surface_roles.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:ek_shathe_mobile/core/widgets/member_avatar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// The user's photo (or initials) in a white ring; opens the Profile tab.
class ProfileAvatarButton extends StatelessWidget {
  const ProfileAvatarButton({
    required this.name,
    required this.imageUrl,
    super.key,
  });

  final String? name;
  final String? imageUrl;

  /// Logical size passed to MemberAvatar (it applies `.sp` itself).
  static const double _size = 50;

  @override
  Widget build(BuildContext context) {
    final accent = context.brandAccent;

    return Tooltip(
      message: context.language.profileMyTitle,
      child: GestureDetector(
        onTap: () => context.go(AppRoutePaths.myProfile),
        child: Container(
          padding: EdgeInsets.all(2.r),
          decoration: BoxDecoration(
            color: context.raisedSurface,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: context.color.shadow.withValues(
                  alpha: context.isDarkMode ? 0.25 : 0.08,
                ),
                blurRadius: 14,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: MemberAvatar(
            name: name,
            imageUrl: imageUrl,
            size: _size,
            backgroundColor: accent,
            foregroundColor: context.onBrandAccent,
          ),
        ),
      ),
    );
  }
}
