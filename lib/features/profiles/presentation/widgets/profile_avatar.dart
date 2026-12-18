import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:material_ui/material_ui.dart';

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({
    required this.name,
    this.avatarUrl,
    this.radius = 28,
    this.onTap,
    super.key,
  });

  final String name;
  final String? avatarUrl;
  final double radius;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final trimmed = name.trim();
    final initial = trimmed.isEmpty ? '?' : trimmed[0].toUpperCase();
    final url = avatarUrl?.trim();
    final child = CircleAvatar(
      radius: radius,
      backgroundColor: context.color.surface,
      backgroundImage: url != null && url.isNotEmpty ? NetworkImage(url) : null,
      child: url == null || url.isEmpty
          ? Text(
              initial,
              style: TextStyle(
                fontSize: radius * 0.7,
                color: context.color.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            )
          : null,
    );

    if (onTap == null) return child;
    return InkWell(
      onTap: onTap,
      customBorder: const CircleBorder(),
      child: Padding(
        padding: EdgeInsets.all(AppSize.spaceXs),
        child: child,
      ),
    );
  }
}
