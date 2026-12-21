import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/router/app_routes.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/riverpod/auth_providers.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/widgets/auth_shell.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/widgets/otp_verification_view.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Enter the 6-digit code emailed at sign up. Success signs the user in.
class VerifyEmailPage extends ConsumerWidget {
  const VerifyEmailPage({
    required this.email,
    this.resendOnOpen = false,
    super.key,
  });

  final String email;

  /// Email a fresh code on open (login found the account unverified).
  final bool resendOnOpen;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final language = context.language;
    return OtpVerificationView(
      title: language.verifyEmailTitle,
      subtitle: language.verifyEmailSubtitle(email),
      resendOnOpen: resendOnOpen,
      onSubmit: (code) async {
        final result = await ref
            .read(verifyEmailUseCaseProvider)
            .call(email: email, code: code);
        return result.fold<Failure?>((failure) => failure, (_) {
          // Verify returns tokens: the user is now signed in.
          ref
            ..invalidate(isAuthenticatedProvider)
            ..invalidate(currentUserProvider);
          return null;
        });
      },
      onResend: () async {
        final result = await ref
            .read(resendVerificationUseCaseProvider)
            .call(email: email);
        return result.fold<Failure?>((failure) => failure, (_) => null);
      },
      onVerified: () {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(language.verifyEmailSuccess)));
        context.go(AppRoutePaths.discover);
      },
      footer: AuthFooterLink(
        prompt: language.verifyEmailWrongEmail,
        action: language.registerHaveAccount,
        onTap: () => context.go(AppRoutePaths.login),
      ),
    );
  }
}
