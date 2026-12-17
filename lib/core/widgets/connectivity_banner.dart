import 'package:ek_shathe_mobile/core/connectivity/connectivity_service.dart';
import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

/// Connectivity status banner using theme colors.
class ConnectivityBanner extends ConsumerWidget {
  const ConnectivityBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncStatus = ref.watch(connectivityStreamProvider);
    final isOnline = asyncStatus.maybeWhen(
      data: (online) => online,
      orElse: () => true,
    );

    if (isOnline) {
      return const SizedBox.shrink();
    }

    final colors = context.color;
    final textStyles = context.textStyle;

    return Material(
      color: colors.errorContainer,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppSize.spaceLg,
            vertical: AppSize.spaceSm,
          ),
          child: Row(
            children: [
              Icon(
                Icons.wifi_off,
                color: colors.onErrorContainer,
                size: 18.sp,
              ),
              SizedBox(width: AppSize.spaceSm),
              Expanded(
                child: Text(
                  context.language.connectivityOffline,
                  style: textStyles.bodySmall.copyWith(
                    color: colors.onErrorContainer,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              TextButton(
                onPressed: () => ref.invalidate(connectivityStreamProvider),
                style: TextButton.styleFrom(
                  foregroundColor: colors.onErrorContainer,
                  padding: EdgeInsets.symmetric(horizontal: AppSize.spaceSm),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(context.language.connectivityRetry),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Animated connectivity status indicator.
class ConnectivityIndicator extends ConsumerWidget {
  const ConnectivityIndicator({super.key, this.size = 8});

  final double size;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncStatus = ref.watch(connectivityStreamProvider);
    final isOnline = asyncStatus.maybeWhen(
      data: (online) => online,
      orElse: () => true,
    );

    final colors = context.color;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: size.sp,
      height: size.sp,
      decoration: BoxDecoration(
        color: isOnline ? colors.success : colors.error,
        shape: BoxShape.circle,
      ),
    );
  }
}
