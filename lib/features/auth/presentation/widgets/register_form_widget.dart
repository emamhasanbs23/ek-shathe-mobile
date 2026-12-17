import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/router/app_routes.dart';
import 'package:ek_shathe_mobile/core/theme/app_assets.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:ek_shathe_mobile/core/widgets/app_loading_indicator.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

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
    final colors = context.color;
    final textStyles = context.textStyle;

    return Form(
      key: widget.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Hero Logo with gradient background
          Container(
            padding: EdgeInsets.all(AppSize.space2xl),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  colors.secondaryContainer,
                  colors.secondaryContainer.withValues(alpha: 0.5),
                ],
              ),
              borderRadius: BorderRadius.circular(AppSize.radiusXl),
            ),
            child: Image.asset(
              AppAssets.appLogo,
              height: 100.h,
              fit: BoxFit.contain,
            ),
          ),

          SizedBox(height: AppSize.space2xl),

          // Welcome text
          Text(
            language.registerTitle,
            style: textStyles.headlineSmall.copyWith(
              color: colors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: AppSize.spaceSm),
          Text(
            language.registerSubtitle,
            style: textStyles.bodyMedium.copyWith(
              color: colors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),

          SizedBox(height: AppSize.space2xl),

          // Name field
          TextFormField(
            controller: widget.nameController,
            decoration: InputDecoration(
              labelText: language.registerNameLabel,
              prefixIcon: Icon(Icons.person_outline, color: colors.icon),
            ),
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.name],
            validator: (value) {
              if (value == null || value.trim().length < 2) {
                return language.registerNameRequired;
              }
              return null;
            },
          ),

          SizedBox(height: AppSize.spaceLg),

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
              helperText: language.registerPasswordHint,
            ),
            obscureText: _obscurePassword,
            textInputAction: TextInputAction.done,
            onFieldSubmitted: (_) => widget.onSubmit(),
            validator: (value) {
              if (value == null || value.length < 8) {
                return language.registerPasswordMin;
              }
              return null;
            },
          ),

          SizedBox(height: AppSize.space2xl),

          // Submit button
          FilledButton(
            onPressed: widget.isSubmitting ? null : widget.onSubmit,
            child: widget.isSubmitting
                ? const AppLoadingIndicator.small(color: Colors.white)
                : Text(language.registerSubmit),
          ),

          SizedBox(height: AppSize.spaceLg),

          // Login link
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                language.registerHaveAccountPrefix,
                style: textStyles.bodyMedium.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              TextButton(
                onPressed: widget.isSubmitting
                    ? null
                    : () => context.go(AppRoutePaths.login),
                child: Text(language.registerHaveAccount),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
