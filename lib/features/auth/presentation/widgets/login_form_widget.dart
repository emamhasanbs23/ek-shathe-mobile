import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/router/app_routes.dart';
import 'package:ek_shathe_mobile/core/theme/app_assets.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:ek_shathe_mobile/core/widgets/app_loading_indicator.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class LoginFormWidget extends StatefulWidget {
  const LoginFormWidget({
    required this.formKey,
    required this.emailController,
    required this.passwordController,
    required this.rememberMe,
    required this.onRememberMeChanged,
    required this.isSubmitting,
    required this.onSubmit,
    super.key,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final bool rememberMe;
  final ValueChanged<bool> onRememberMeChanged;
  final bool isSubmitting;
  final VoidCallback onSubmit;

  @override
  State<LoginFormWidget> createState() => _LoginFormWidgetState();
}

class _LoginFormWidgetState extends State<LoginFormWidget> {
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    final language = context.language;
    final colors = context.color;
    final textStyles = context.textStyle;

    return Form(
      key: widget.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Hero Logo with gradient background
          Container(
            padding: EdgeInsets.all(AppSize.space3xl),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  colors.primaryContainer,
                  colors.primaryContainer.withValues(alpha: 0.5),
                ],
              ),
              borderRadius: BorderRadius.circular(AppSize.radiusXl),
            ),
            child: Image.asset(
              AppAssets.appLogo,
              fit: BoxFit.contain,
              height: 120.h,
            ),
          ),

          SizedBox(height: AppSize.space3xl),

          // Welcome text
          Text(
            language.loginWelcomeTitle,
            style: textStyles.headlineSmall.copyWith(
              color: colors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: AppSize.spaceSm),
          Text(
            language.loginWelcomeSubtitle,
            style: textStyles.bodyMedium.copyWith(
              color: colors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),

          SizedBox(height: AppSize.space2xl),

          // Email field
          TextFormField(
            controller: widget.emailController,
            decoration: InputDecoration(
              labelText: language.loginEmailLabel,
              prefixIcon: Icon(Icons.email_outlined, color: colors.icon),
            ),
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.email],
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return language.loginEmailRequired;
              }
              return null;
            },
          ),

          SizedBox(height: AppSize.spaceLg),

          // Password field with visibility toggle
          TextFormField(
            controller: widget.passwordController,
            decoration: InputDecoration(
              labelText: language.loginPasswordLabel,
              prefixIcon: Icon(Icons.lock_outline, color: colors.icon),
              suffixIcon: IconButton(
                onPressed: () {
                  setState(() => _obscurePassword = !_obscurePassword);
                },
                icon: Icon(
                  _obscurePassword
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  color: colors.icon,
                ),
              ),
            ),
            obscureText: _obscurePassword,
            textInputAction: TextInputAction.done,
            onFieldSubmitted: (_) => widget.onSubmit(),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return language.loginPasswordRequired;
              }
              return null;
            },
          ),

          SizedBox(height: AppSize.spaceSm),

          // Remember me checkbox
          Row(
            children: [
              Checkbox(
                value: widget.rememberMe,
                onChanged: widget.isSubmitting
                    ? null
                    : (value) => widget.onRememberMeChanged(value ?? false),
              ),
              GestureDetector(
                onTap: widget.isSubmitting
                    ? null
                    : () => widget.onRememberMeChanged(!widget.rememberMe),
                child: Text(
                  language.loginRememberMe,
                  style: textStyles.bodyMedium.copyWith(
                    color: colors.textSecondary,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: AppSize.space2xl),

          // Submit button
          FilledButton(
            onPressed: widget.isSubmitting ? null : widget.onSubmit,
            child: widget.isSubmitting
                ? const AppLoadingIndicator.small(color: Colors.white)
                : Text(language.loginSubmit),
          ),

          SizedBox(height: AppSize.spaceLg),

          // Register link
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                language.loginNoAccount,
                style: textStyles.bodyMedium.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              TextButton(
                onPressed: widget.isSubmitting
                    ? null
                    : () => context.push(AppRoutePaths.register),
                child: Text(language.loginCreateAccount),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
