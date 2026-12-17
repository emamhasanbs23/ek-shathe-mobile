import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

/// Circular avatar with initials fallback for member display.
class MemberAvatar extends StatelessWidget {
  const MemberAvatar({
    super.key,
    this.name,
    this.imageUrl,
    this.size = 40,
    this.backgroundColor,
    this.foregroundColor,
  });

  /// The member's display name (used for initials).
  final String? name;

  /// Optional avatar image URL.
  final String? imageUrl;

  /// Avatar size in logical pixels.
  final double size;

  /// Custom background color.
  final Color? backgroundColor;

  /// Custom foreground (text/icon) color.
  final Color? foregroundColor;

  String get _initials {
    if (name == null || name!.trim().isEmpty) return '?';

    final parts = name!.trim().split(RegExp(r'\s+'));
    if (parts.length == 1) {
      return parts[0].substring(0, 1).toUpperCase();
    }
    return '${parts[0].substring(0, 1)}${parts.last.substring(0, 1)}'
        .toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final bgColor = backgroundColor ?? colors.primaryContainer;
    final fgColor = foregroundColor ?? colors.onPrimaryContainer;

    if (imageUrl != null && imageUrl!.isNotEmpty) {
      return CircleAvatar(
        radius: size.sp / 2,
        backgroundImage: NetworkImage(imageUrl!),
        backgroundColor: bgColor,
        onBackgroundImageError: (_, __) {},
        child: null,
      );
    }

    return CircleAvatar(
      radius: size.sp / 2,
      backgroundColor: bgColor,
      child: Text(
        _initials,
        style: TextStyle(
          color: fgColor,
          fontSize: size.sp * 0.4,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

/// Stacked avatar group for displaying multiple members.
class MemberAvatarStack extends StatelessWidget {
  const MemberAvatarStack({
    super.key,
    required this.names,
    this.maxDisplay = 3,
    this.avatarSize = 32,
    this.overlap = 0.3,
  });

  /// List of member names.
  final List<String> names;

  /// Maximum number of avatars to display before showing "+N".
  final int maxDisplay;

  /// Individual avatar size.
  final double avatarSize;

  /// Overlap ratio (0.0 - 1.0).
  final double overlap;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final displayCount = names.length > maxDisplay ? maxDisplay : names.length;
    final remaining = names.length - maxDisplay;
    final effectiveOverlap = avatarSize.sp * overlap;

    return SizedBox(
      height: avatarSize.sp,
      width: (avatarSize.sp * (displayCount + (remaining > 0 ? 1 : 0))) -
          (effectiveOverlap * (displayCount - 1 + (remaining > 0 ? 1 : 0))),
      child: Stack(
        children: [
          for (int i = 0; i < displayCount; i++)
            Positioned(
              left: i * (avatarSize.sp - effectiveOverlap),
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: colors.scaffold,
                    width: 2,
                  ),
                ),
                child: MemberAvatar(
                  name: names[i],
                  size: avatarSize - 4,
                ),
              ),
            ),
          if (remaining > 0)
            Positioned(
              left: displayCount * (avatarSize.sp - effectiveOverlap),
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: colors.scaffold,
                    width: 2,
                  ),
                ),
                child: CircleAvatar(
                  radius: (avatarSize - 4).sp / 2,
                  backgroundColor: colors.surfaceContainerHigh,
                  child: Text(
                    '+$remaining',
                    style: TextStyle(
                      color: colors.textSecondary,
                      fontSize: (avatarSize * 0.35).sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Avatar with optional online/offline indicator.
class MemberAvatarWithStatus extends StatelessWidget {
  const MemberAvatarWithStatus({
    super.key,
    this.name,
    this.imageUrl,
    this.size = 40,
    this.isOnline = false,
    this.showStatus = true,
  });

  final String? name;
  final String? imageUrl;
  final double size;
  final bool isOnline;
  final bool showStatus;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;

    return Stack(
      children: [
        MemberAvatar(
          name: name,
          imageUrl: imageUrl,
          size: size,
        ),
        if (showStatus)
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              width: size.sp * 0.3,
              height: size.sp * 0.3,
              decoration: BoxDecoration(
                color: isOnline ? colors.success : colors.disabled,
                shape: BoxShape.circle,
                border: Border.all(
                  color: colors.scaffold,
                  width: 2,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
