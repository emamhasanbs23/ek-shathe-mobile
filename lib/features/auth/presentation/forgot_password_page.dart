import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/network/api/api_response_utils.dart';
import 'package:ek_shathe_mobile/core/router/app_routes.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/widgets/app_button.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/riverpod/auth_providers.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/widgets/auth_shell.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Password reset step 1: ask for the account email and send a code.
class ForgotPasswordPage extends ConsumerStatefulWidget {
  const ForgotPasswordPage({this.initialEmail, super.key});

  /// Pre-filled from the login form.
  final String? initialEmail;

  @override
  ConsumerState<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends ConsumerState<ForgotPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  late final _emailController = TextEditingController(
    text: widget.initialEmail ?? '',
  );
  bool _sending = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_sending || !_formKey.currentState!.validate()) return;

    final email = _emailController.text.trim();
    setState(() => _sending = true);
    final result = await ref
        .read(requestPasswordResetUseCaseProvider)
        .call(email: email);
    if (!mounted) return;
    setState(() => _sending = false);

    final failure = result.fold((f) => f, (_) => null);
    // A code sent moments ago is still valid: carry on to the code screen.
    final recentlySent =
        failure is ApiFailure && failure.errorCode == ApiErrorCodes.otpCooldown;
    if (failure != null && !recentlySent) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(failure.toMessage(context))));
      return;
    }
    await context.push(AppRoutePaths.resetCodePath(email));
  }

  @override
  Widget build(BuildContext context) {
    final language = context.language;

    return AuthShell(
      title: language.forgotPasswordTitle,
      subtitle: language.forgotPasswordSubtitle,
      form: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AuthField(
              label: language.loginEmailLabel,
              controller: _emailController,
              icon: Icons.mail_outline_rounded,
              hint: language.authEmailHint,
              enabled: !_sending,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.done,
              autofillHints: const [AutofillHints.email],
              onFieldSubmitted: (_) => _submit(),
              validator: (value) => value == null || value.trim().isEmpty
                  ? language.loginEmailRequired
                  : null,
            ),
            SizedBox(height: AppSize.spaceLg),
            AppButton(
              label: language.forgotPasswordSubmit,
              busy: _sending,
              onPressed: _submit,
            ),
          ],
        ),
      ),
      footer: AuthFooterLink(
        prompt: language.forgotPasswordRemembered,
        action: language.registerHaveAccount,
        onTap: _sending ? null : () => context.go(AppRoutePaths.login),
      ),
    );
  }
}
