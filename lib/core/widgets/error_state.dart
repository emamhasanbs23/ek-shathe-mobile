import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:ek_shathe_mobile/core/widgets/app_button.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

/// Error display widget with icon, message, and retry button.
class ErrorState extends StatelessWidget {
  const ErrorState({
    super.key,
    required this.message,
    this.title,
    this.icon,
    this.onRetry,
    this.retryLabel,
    this.compact = false,
  });

  /// The error message to display.
  final String message;

  /// Optional title above the message.
  final String? title;

  /// Custom icon (defaults to error icon).
  final IconData? icon;

  /// Callback for retry button.
  final VoidCallback? onRetry;

  /// Custom retry button label.
  final String? retryLabel;

  /// Whether to use compact layout.
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;

    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppSize.space3xl),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsets.all(compact ? 16.sp : 24.sp),
              decoration: BoxDecoration(
                color: colors.errorContainer,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon ?? Icons.error_outline,
                size: compact ? 40.sp : 56.sp,
                color: colors.onErrorContainer,
              ),
            ),
            SizedBox(height: compact ? AppSize.spaceLg : AppSize.space2xl),
            if (title != null) ...[
              Text(
                title!,
                style: compact
                    ? textStyles.titleMedium.copyWith(
                        color: colors.textPrimary,
                        fontWeight: FontWeight.w600,
                      )
                    : textStyles.titleLarge.copyWith(
                        color: colors.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: AppSize.spaceSm),
            ],
            Text(
              message,
              style: textStyles.bodyMedium.copyWith(
                color: title != null
                    ? colors.textSecondary
                    : colors.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) ...[
              SizedBox(height: compact ? AppSize.spaceLg : AppSize.space2xl),
              AppButton(
                label: retryLabel ?? 'Try Again',
                outlined: true,
                expand: false,
                onPressed: onRetry,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Pre-configured error state for network errors.
class NetworkErrorState extends StatelessWidget {
  const NetworkErrorState({super.key, this.onRetry});

  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return ErrorState(
      icon: Icons.wifi_off_outlined,
      title: 'Connection Error',
      message: 'Please check your internet connection and try again.',
      onRetry: onRetry,
    );
  }
}

/// Pre-configured error state for generic server errors.
class ServerErrorState extends StatelessWidget {
  const ServerErrorState({super.key, this.onRetry});

  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return ErrorState(
      icon: Icons.cloud_off_outlined,
      title: 'Server Error',
      message: 'Something went wrong on our end. Please try again later.',
      onRetry: onRetry,
    );
  }
}

/// Inline error banner for smaller error displays.
class ErrorBanner extends StatelessWidget {
  const ErrorBanner({
    super.key,
    required this.message,
    this.onRetry,
    this.onDismiss,
  });

  final String message;
  final VoidCallback? onRetry;
  final VoidCallback? onDismiss;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: AppSize.spaceLg),
      padding: EdgeInsets.all(AppSize.spaceMd),
      decoration: BoxDecoration(
        color: colors.errorContainer,
        borderRadius: BorderRadius.circular(AppSize.radius),
      ),
      child: Row(
        children: [
          Icon(
            Icons.error_outline,
            color: colors.onErrorContainer,
            size: 20.sp,
          ),
          SizedBox(width: AppSize.spaceSm),
          Expanded(
            child: Text(
              message,
              style: textStyles.bodySmall.copyWith(
                color: colors.onErrorContainer,
              ),
            ),
          ),
          if (onRetry != null)
            TextButton(
              onPressed: onRetry,
              style: TextButton.styleFrom(
                foregroundColor: colors.onErrorContainer,
                padding: EdgeInsets.symmetric(horizontal: AppSize.spaceSm),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: const Text('Retry'),
            ),
          if (onDismiss != null)
            IconButton(
              onPressed: onDismiss,
              icon: Icon(Icons.close, size: 18.sp),
              color: colors.onErrorContainer,
              padding: EdgeInsets.zero,
              constraints: BoxConstraints(minWidth: 32.w, minHeight: 32.h),
            ),
        ],
      ),
    );
  }
}
