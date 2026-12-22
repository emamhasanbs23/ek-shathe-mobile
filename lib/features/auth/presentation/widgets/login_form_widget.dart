import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/theme/app_palette.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/surface_roles.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:ek_shathe_mobile/core/validation/email_validator.dart';
import 'package:ek_shathe_mobile/core/widgets/app_button.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/widgets/auth_shell.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

/// Email, password, remember me and the sign in button. Sits inside the
/// [AuthShell] card.
class LoginFormWidget extends StatefulWidget {
  const LoginFormWidget({
    required this.formKey,
    required this.emailController,
    required this.passwordController,
    required this.rememberMe,
    required this.onRememberMeChanged,
    required this.isSubmitting,
    required this.onSubmit,
    required this.onForgotPassword,
    super.key,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final bool rememberMe;
  final ValueChanged<bool> onRememberMeChanged;
  final bool isSubmitting;
  final VoidCallback onSubmit;
  final VoidCallback onForgotPassword;

  @override
  State<LoginFormWidget> createState() => _LoginFormWidgetState();
}

class _LoginFormWidgetState extends State<LoginFormWidget> {
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    final language = context.language;
    final colors = context.color;
    final busy = widget.isSubmitting;

    return Form(
      key: widget.formKey,
      child: AutofillGroup(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AuthField(
              label: language.loginEmailLabel,
              controller: widget.emailController,
              icon: Icons.mail_outline_rounded,
              hint: language.authEmailHint,
              enabled: !busy,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.email],
              validator: emailValidator(context),
            ),
            SizedBox(height: AppSize.spaceMd),
            AuthField(
              label: language.loginPasswordLabel,
              controller: widget.passwordController,
              icon: Icons.lock_outline_rounded,
              hint: language.loginPasswordHint,
              enabled: !busy,
              obscureText: _obscurePassword,
              textInputAction: TextInputAction.done,
              autofillHints: const [AutofillHints.password],
              onFieldSubmitted: (_) => widget.onSubmit(),
              suffix: AuthPasswordToggle(
                obscured: _obscurePassword,
                onPressed: () =>
                    setState(() => _obscurePassword = !_obscurePassword),
              ),
              validator: (value) => value == null || value.isEmpty
                  ? language.loginPasswordRequired
                  : null,
            ),
            SizedBox(height: AppSize.spaceMd),
            // Remember me (left) and forgot password (right)
            Row(
              children: [
                InkWell(
                  borderRadius: BorderRadius.circular(AppSize.radius),
                  onTap: busy
                      ? null
                      : () => widget.onRememberMeChanged(!widget.rememberMe),
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: AppSize.spaceXs),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox.square(
                          dimension: 24.r,
                          child: Checkbox(
                            value: widget.rememberMe,
                            onChanged: busy
                                ? null
                                : (value) => widget.onRememberMeChanged(
                                    value ?? false,
                                  ),
                            activeColor: context.brandAccent,
                            checkColor: context.onBrandAccent,
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                            visualDensity: VisualDensity.compact,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4.r),
                            ),
                            side: BorderSide(
                              color: colors.outlineVariant,
                              width: 1.5,
                            ),
                          ),
                        ),
                        SizedBox(width: AppSize.spaceXs),
                        Text(
                          language.loginRememberMe,
                          style: context.textStyle.bodyMedium.copyWith(
                            color: AppPalette.primaryContainerDark,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const Spacer(),
                TextButton(
                  onPressed: busy ? null : widget.onForgotPassword,
                  style: TextButton.styleFrom(
                    foregroundColor: AppPalette.accent,
                    padding: EdgeInsets.symmetric(horizontal: AppSize.spaceXs),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    language.loginForgotPassword,
                    style: context.textStyle.bodyMedium.copyWith(
                      color: AppPalette.primaryContainerDark,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: AppSize.spaceLg),
            AppButton(
              label: language.loginSubmit,
              busy: busy,
              onPressed: widget.onSubmit,
            ),
          ],
        ),
      ),
    );
  }
}
