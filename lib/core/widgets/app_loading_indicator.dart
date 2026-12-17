import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

/// App loading indicator with theme-aware styling and size variants.
class AppLoadingIndicator extends StatelessWidget {
  const AppLoadingIndicator({
    super.key,
    this.size = AppLoadingSize.medium,
    this.color,
    this.strokeWidth,
  });

  /// Creates a small loading indicator.
  const AppLoadingIndicator.small({super.key, this.color})
      : size = AppLoadingSize.small,
        strokeWidth = null;

  /// Creates a large loading indicator.
  const AppLoadingIndicator.large({super.key, this.color})
      : size = AppLoadingSize.large,
        strokeWidth = null;

  final AppLoadingSize size;
  final Color? color;
  final double? strokeWidth;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;

    final double dimension;
    final double stroke;

    switch (size) {
      case AppLoadingSize.small:
        dimension = 20.sp;
        stroke = 2.0;
      case AppLoadingSize.medium:
        dimension = 32.sp;
        stroke = 3.0;
      case AppLoadingSize.large:
        dimension = 48.sp;
        stroke = 4.0;
    }

    return Center(
      child: SizedBox(
        width: dimension,
        height: dimension,
        child: CircularProgressIndicator(
          strokeWidth: strokeWidth ?? stroke,
          color: color ?? colors.primary,
          backgroundColor: colors.primaryContainer.withValues(alpha: 0.3),
        ),
      ),
    );
  }
}

/// Size variants for loading indicator.
enum AppLoadingSize {
  small,
  medium,
  large,
}

/// Full-screen loading overlay.
class LoadingOverlay extends StatelessWidget {
  const LoadingOverlay({
    super.key,
    this.message,
  });

  final String? message;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;

    return Container(
      color: colors.scrim.withValues(alpha: 0.3),
      child: Center(
        child: Card(
          child: Padding(
            padding: EdgeInsets.all(24.sp),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const AppLoadingIndicator.large(),
                if (message != null) ...[
                  SizedBox(height: 16.h),
                  Text(
                    message!,
                    style: textStyles.bodyMedium.copyWith(
                      color: colors.textSecondary,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Linear progress indicator with label.
class AppLinearProgress extends StatelessWidget {
  const AppLinearProgress({
    super.key,
    this.value,
    this.label,
    this.showPercentage = false,
  });

  /// Progress value (0.0 to 1.0). Null for indeterminate.
  final double? value;

  /// Optional label text.
  final String? label;

  /// Whether to show percentage text.
  final bool showPercentage;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (label != null || (showPercentage && value != null))
          Padding(
            padding: EdgeInsets.only(bottom: 8.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (label != null)
                  Text(
                    label!,
                    style: textStyles.labelMedium.copyWith(
                      color: colors.textSecondary,
                    ),
                  ),
                if (showPercentage && value != null)
                  Text(
                    '${(value! * 100).round()}%',
                    style: textStyles.labelMedium.copyWith(
                      color: colors.textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
              ],
            ),
          ),
        ClipRRect(
          borderRadius: BorderRadius.circular(4.r),
          child: LinearProgressIndicator(
            value: value,
            minHeight: 6.h,
            backgroundColor: colors.primaryContainer.withValues(alpha: 0.3),
            color: colors.primary,
          ),
        ),
      ],
    );
  }
}
