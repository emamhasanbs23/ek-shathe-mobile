import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/widgets/app_button.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/widgets/auth_shell.dart';
import 'package:material_ui/material_ui.dart';

/// Name, email, password and the sign up button. Sits inside the
/// [AuthShell] card.
class RegisterFormWidget extends StatefulWidget {
  const RegisterFormWidget({
    required this.formKey,
    required this.nameController,
    required this.emailController,
    required this.passwordController,
    required this.isSubmitting,
    required this.onSubmit,
    super.key,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final bool isSubmitting;
  final VoidCallback onSubmit;

  @override
  State<RegisterFormWidget> createState() => _RegisterFormWidgetState();
}

class _RegisterFormWidgetState extends State<RegisterFormWidget> {
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    final language = context.language;
    final busy = widget.isSubmitting;

    return Form(
      key: widget.formKey,
      child: AutofillGroup(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AuthField(
              label: language.registerNameLabel,
              controller: widget.nameController,
              icon: Icons.person_outline_rounded,
              hint: language.authNameHint,
              enabled: !busy,
              textCapitalization: TextCapitalization.words,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.name],
              validator: (value) => value == null || value.trim().length < 2
                  ? language.registerNameRequired
                  : null,
            ),
            SizedBox(height: AppSize.spaceMd),
            AuthField(
              label: language.loginEmailLabel,
              controller: widget.emailController,
              icon: Icons.mail_outline_rounded,
              hint: language.authEmailHint,
              enabled: !busy,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.email],
              validator: (value) => value == null || value.trim().isEmpty
                  ? language.loginEmailRequired
                  : null,
            ),
            SizedBox(height: AppSize.spaceMd),
            AuthField(
              label: language.loginPasswordLabel,
              controller: widget.passwordController,
              icon: Icons.lock_outline_rounded,
              hint: language.registerPasswordPlaceholder,
              enabled: !busy,
              obscureText: _obscurePassword,
              textInputAction: TextInputAction.done,
              autofillHints: const [AutofillHints.newPassword],
              onFieldSubmitted: (_) => widget.onSubmit(),
              suffix: AuthPasswordToggle(
                obscured: _obscurePassword,
                onPressed: () =>
                    setState(() => _obscurePassword = !_obscurePassword),
              ),
              // The 8-character rule shows here only when Sign up fails it.
              validator: (value) => value == null || value.length < 8
                  ? language.registerPasswordMin
                  : null,
            ),
            SizedBox(height: AppSize.spaceLg),
            AppButton(
              label: language.registerSubmit,
              busy: busy,
              onPressed: widget.onSubmit,
            ),
          ],
        ),
      ),
    );
  }
}
