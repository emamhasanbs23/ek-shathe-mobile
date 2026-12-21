import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/router/app_routes.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/riverpod/auth_providers.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/widgets/auth_shell.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/widgets/otp_verification_view.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Password reset step 2: enter the emailed code to get a reset token.
class ResetCodePage extends ConsumerStatefulWidget {
  const ResetCodePage({required this.email, super.key});

  final String email;

  @override
  ConsumerState<ResetCodePage> createState() => _ResetCodePageState();
}

class _ResetCodePageState extends ConsumerState<ResetCodePage> {
  late String _resetToken;

  @override
  Widget build(BuildContext context) {
    final language = context.language;

    return OtpVerificationView(
      title: language.resetCodeTitle,
      subtitle: language.verifyEmailSubtitle(widget.email),
      onSubmit: (code) async {
        final result = await ref
            .read(verifyResetCodeUseCaseProvider)
            .call(email: widget.email, code: code);
        return result.fold<Failure?>((failure) => failure, (token) {
          _resetToken = token;
          return null;
        });
      },
      onResend: () async {
        final result = await ref
            .read(requestPasswordResetUseCaseProvider)
            .call(email: widget.email);
        return result.fold<Failure?>((failure) => failure, (_) => null);
      },
      // Replace this screen: the code is spent, so back shouldn't return here.
      onVerified: () => context.pushReplacement(
        AppRoutePaths.resetPassword,
        extra: ResetPasswordArgs(email: widget.email, resetToken: _resetToken),
      ),
      footer: AuthFooterLink(
        prompt: language.forgotPasswordRemembered,
        action: language.registerHaveAccount,
        onTap: () => context.go(AppRoutePaths.login),
      ),
    );
  }
}
