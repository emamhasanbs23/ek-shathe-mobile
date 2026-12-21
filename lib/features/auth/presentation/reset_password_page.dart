import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/network/api/api_response_utils.dart';
import 'package:ek_shathe_mobile/core/router/app_routes.dart';
import 'package:ek_shathe_mobile/core/storage/secure_storage_service.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/widgets/app_button.dart';
import 'package:ek_shathe_mobile/features/auth/data/remember_me_store.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/riverpod/auth_providers.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/widgets/auth_shell.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Password reset step 3: choose a new password, then sign in with it.
class ResetPasswordPage extends ConsumerStatefulWidget {
  const ResetPasswordPage({required this.args, super.key});

  final ResetPasswordArgs args;

  @override
  ConsumerState<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends ConsumerState<ResetPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirm = true;
  bool _saving = false;

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _showMessage(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  /// "Remember me" stores the password: keep it in step with the new one.
  Future<void> _updateRememberedPassword(String password) async {
    final store = RememberMeStore(ref.read(secureStorageServiceProvider));
    final saved = await store.read();
    final sameAccount =
        saved != null &&
        saved.email.trim().toLowerCase() ==
            widget.args.email.trim().toLowerCase();
    if (sameAccount) {
      await store.save(email: saved.email, password: password);
    }
  }

  Future<void> _submit() async {
    if (_saving || !_formKey.currentState!.validate()) return;

    final password = _passwordController.text;
    setState(() => _saving = true);
    final result = await ref
        .read(resetPasswordUseCaseProvider)
        .call(resetToken: widget.args.resetToken, password: password);
    if (!mounted) return;

    final failure = result.fold((f) => f, (_) => null);
    if (failure != null) {
      setState(() => _saving = false);
      _showMessage(failure.toMessage(context));
      // Token expired or used: start over from the email step.
      if (failure is ApiFailure &&
          failure.errorCode == ApiErrorCodes.invalidResetToken) {
        context.go(AppRoutePaths.forgotPasswordPath(widget.args.email));
      }
      return;
    }

    await _updateRememberedPassword(password);
    if (!mounted) return;
    _showMessage(context.language.resetPasswordSuccess);
    context.go(AppRoutePaths.loginPath(email: widget.args.email));
  }

  @override
  Widget build(BuildContext context) {
    final language = context.language;

    return AuthShell(
      title: language.resetPasswordTitle,
      subtitle: language.resetPasswordSubtitle,
      form: Form(
        key: _formKey,
        child: AutofillGroup(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AuthField(
                label: language.resetPasswordNewLabel,
                controller: _passwordController,
                icon: Icons.lock_outline_rounded,
                hint: language.registerPasswordPlaceholder,
                enabled: !_saving,
                obscureText: _obscurePassword,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.newPassword],
                suffix: AuthPasswordToggle(
                  obscured: _obscurePassword,
                  onPressed: () =>
                      setState(() => _obscurePassword = !_obscurePassword),
                ),
                validator: (value) => value == null || value.length < 8
                    ? language.registerPasswordMin
                    : null,
              ),
              SizedBox(height: AppSize.spaceMd),
              AuthField(
                label: language.resetPasswordConfirmLabel,
                controller: _confirmController,
                icon: Icons.lock_outline_rounded,
                hint: language.resetPasswordConfirmHint,
                enabled: !_saving,
                obscureText: _obscureConfirm,
                textInputAction: TextInputAction.done,
                autofillHints: const [AutofillHints.newPassword],
                onFieldSubmitted: (_) => _submit(),
                suffix: AuthPasswordToggle(
                  obscured: _obscureConfirm,
                  onPressed: () =>
                      setState(() => _obscureConfirm = !_obscureConfirm),
                ),
                validator: (value) => value != _passwordController.text
                    ? language.resetPasswordMismatch
                    : null,
              ),
              SizedBox(height: AppSize.spaceLg),
              AppButton(
                label: language.resetPasswordSubmit,
                busy: _saving,
                onPressed: _submit,
              ),
            ],
          ),
        ),
      ),
      footer: AuthFooterLink(
        prompt: language.forgotPasswordRemembered,
        action: language.registerHaveAccount,
        onTap: _saving ? null : () => context.go(AppRoutePaths.login),
      ),
    );
  }
}
