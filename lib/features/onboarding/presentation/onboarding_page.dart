import 'dart:async';

import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/router/app_routes.dart';
import 'package:ek_shathe_mobile/core/theme/app_assets.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:ek_shathe_mobile/features/onboarding/presentation/onboarding_content.dart';
import 'package:ek_shathe_mobile/features/onboarding/presentation/widgets/onboarding_parts.dart';
import 'package:ek_shathe_mobile/features/splash/presentation/riverpod/splash_providers.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// First-launch intro: three swipeable slides (discover, plan, split), then
/// a welcome page with sign-up and sign-in. Shown once per device, signed
/// out; reaching the welcome page marks it as seen.
class OnboardingPage extends ConsumerStatefulWidget {
  const OnboardingPage({super.key});

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  final _controller = PageController();
  var _page = 0;
  var _precached = false;
  var _markedSeen = false;

  /// Three slides, then the welcome page.
  static const _welcomeIndex = 3;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_precached) return;
    _precached = true;
    // Fetch every photo up front so later pages don't open on a blank tint.
    for (final url in OnboardingImages.all) {
      unawaited(precacheImage(NetworkImage(url), context, onError: (_, _) {}));
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _goTo(int index) {
    _controller.animateToPage(
      index,
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeOutCubic,
    );
  }

  void _onPageChanged(int index) {
    setState(() => _page = index);
    if (index == _welcomeIndex) _markSeen();
  }

  void _markSeen() {
    if (_markedSeen) return;
    _markedSeen = true;
    unawaited(ref.read(splashRepositoryProvider).markOnboardingSeen());
  }

  void _openAuth(String path) {
    _markSeen();
    // Pushed, so Back returns to the welcome page.
    unawaited(context.push(path));
  }

  @override
  Widget build(BuildContext context) {
    final language = context.language;
    final slides = onboardingSlides(language);
    final onWelcome = _page >= _welcomeIndex;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      // Light status icons over the photos.
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: OnboardingColors.card(context),
        body: Stack(
          children: [
            PageView(
              controller: _controller,
              onPageChanged: _onPageChanged,
              children: [
                for (var i = 0; i < slides.length; i++)
                  _SlidePage(
                    slide: slides[i],
                    step: i,
                    total: slides.length,
                    onNext: () => _goTo(i + 1),
                  ),
                _WelcomePage(
                  onCreateAccount: () => _openAuth(AppRoutePaths.register),
                  onSignIn: () => _openAuth(AppRoutePaths.login),
                ),
              ],
            ),
            Positioned(
              top: MediaQuery.paddingOf(context).top + AppSize.spaceSm,
              right: AppSize.spaceXl,
              child: IgnorePointer(
                ignoring: onWelcome,
                child: AnimatedOpacity(
                  opacity: onWelcome ? 0 : 1,
                  duration: const Duration(milliseconds: 200),
                  child: ExcludeSemantics(
                    excluding: onWelcome,
                    child: OnboardingSkipButton(
                      label: language.onboardingSkip,
                      onPressed: () => _goTo(_welcomeIndex),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SlidePage extends StatelessWidget {
  const _SlidePage({
    required this.slide,
    required this.step,
    required this.total,
    required this.onNext,
  });

  final OnboardingSlideData slide;
  final int step;
  final int total;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        OnboardingPhoto(url: slide.imageUrl, tint: slide.tint),
        Align(
          alignment: Alignment.bottomCenter,
          child: OnboardingCard(
            // Shorter than the welcome card: just a headline, text and the
            // next button, so more of the photo shows.
            minHeightFactor: 0.34,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                OnboardingHeadline(
                  lead: slide.title,
                  accent: slide.titleAccent,
                ),
                SizedBox(height: 10.r),
                OnboardingBody(slide.body),
                SizedBox(height: AppSize.space2xl),
                SizedBox(height: 30.r),
                Center(
                  child: OnboardingNextButton(
                    fromProgress: step / total,
                    progress: (step + 1) / total,
                    semanticLabel: context.language.onboardingNextStep(
                      step + 1,
                      total,
                    ),
                    onPressed: onNext,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _WelcomePage extends StatelessWidget {
  const _WelcomePage({required this.onCreateAccount, required this.onSignIn});

  final VoidCallback onCreateAccount;
  final VoidCallback onSignIn;

  @override
  Widget build(BuildContext context) {
    final language = context.language;
    final navy = OnboardingColors.card(context);
    final buttonShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(18.r),
    );
    final buttonText = context.textStyle.labelLarge.copyWith(
      fontWeight: FontWeight.w800,
    );
    final buttonSize = Size.fromHeight(56.r);

    return Stack(
      fit: StackFit.expand,
      children: [
        OnboardingPhoto(
          url: OnboardingImages.welcome,
          tint: OnboardingColors.welcomeTint,
        ),
        Align(
          alignment: Alignment.topCenter,
          child: Padding(
            padding: EdgeInsets.only(
              top: MediaQuery.paddingOf(context).top + AppSize.spaceMd,
            ),
            child: SizedBox(
              width: 200.r,
              child: Image.asset(
                AppAssets.appLogo,
                fit: BoxFit.contain,
                semanticLabel: language.appTitle,
              ),
            ),
          ),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: OnboardingCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                OnboardingHeadline(
                  lead: language.onboardingWelcomeTitle,
                  accent: language.onboardingWelcomeTitleAccent,
                  accentOnNewLine: true,
                ),
                SizedBox(height: 10.r),
                OnboardingBody(language.onboardingWelcomeBody),
                SizedBox(height: AppSize.space2xl),
                const Spacer(),
                FilledButton(
                  onPressed: onCreateAccount,
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: navy,
                    minimumSize: buttonSize,
                    shape: buttonShape,
                    textStyle: buttonText,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Flexible(child: Text(language.onboardingCreateAccount)),
                      SizedBox(width: 8.r),
                      Icon(Icons.arrow_forward_rounded, size: 18.r),
                    ],
                  ),
                ),
                SizedBox(height: AppSize.spaceMd),
                OutlinedButton(
                  onPressed: onSignIn,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    minimumSize: buttonSize,
                    shape: buttonShape,
                    side: BorderSide(
                      color: Colors.white.withValues(alpha: 0.4),
                      width: 1.5,
                    ),
                    textStyle: buttonText.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  child: Text(language.onboardingHaveAccount),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
