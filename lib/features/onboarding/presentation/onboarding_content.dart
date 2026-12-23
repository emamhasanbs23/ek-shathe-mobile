import 'package:ek_shathe_mobile/core/theme/app_palette.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:ek_shathe_mobile/l10n/generated/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

/// Photos behind the onboarding pages: free-to-use Pexels photos, loaded
/// from the network at 1200 px wide. Each page shows its tint while its
/// photo loads, or if it fails to load.
abstract final class OnboardingImages {
  static String _pexels(int id) =>
      'https://images.pexels.com/photos/$id/pexels-photo-$id.jpeg'
      '?auto=compress&cs=tinysrgb&w=1200';

  /// Blue sky over a calm sea and a gentle wave on the beach. First page.
  static final String discover = _pexels(39067840);

  /// Friends reading a map together.
  static final String plan = _pexels(9943044);
  // static final String plan = _pexels(1065753);

  /// Friends passing dishes around a shared table.
  static final String split = _pexels(4475470);

  /// Friends running into the sea at Cox's Bazar.
  static final String welcome = _pexels(1748676);

  static final List<String> all = [discover, plan, split, welcome];
}

/// Colours of the onboarding pages, on top of the app palette.
abstract final class OnboardingColors {
  /// Bottom card: the same navy as the sign-in screens.
  static Color card(BuildContext context) =>
      context.isDarkMode ? AppPalette.navBar : context.color.primary;

  static const Color accent = AppPalette.accent;
  static const body = Color(0xFFC3CCE6);

  /// Shown while each photo loads, close to each photo's main colour.
  static const discoverTint = Color(0xFF71BCD3);
  static const planTint = Color(0xFFDCD6CF);
  static const splitTint = Color(0xFFF1E6DA);
  static const welcomeTint = Color(0xFFC4DDE6);
}

/// One of the three intro pages before the welcome page.
class OnboardingSlideData {
  const OnboardingSlideData({
    required this.imageUrl,
    required this.tint,
    required this.title,
    required this.titleAccent,
    required this.body,
  });

  final String imageUrl;
  final Color tint;
  final String title;
  final String titleAccent;
  final String body;
}

List<OnboardingSlideData> onboardingSlides(AppLocalizations l) => [
  OnboardingSlideData(
    imageUrl: OnboardingImages.discover,
    tint: OnboardingColors.discoverTint,
    title: l.onboardingDiscoverTitle,
    titleAccent: l.onboardingDiscoverTitleAccent,
    body: l.onboardingDiscoverBody,
  ),
  OnboardingSlideData(
    imageUrl: OnboardingImages.plan,
    tint: OnboardingColors.planTint,
    title: l.onboardingPlanTitle,
    titleAccent: l.onboardingPlanTitleAccent,
    body: l.onboardingPlanBody,
  ),
  OnboardingSlideData(
    imageUrl: OnboardingImages.split,
    tint: OnboardingColors.splitTint,
    title: l.onboardingSplitTitle,
    titleAccent: l.onboardingSplitTitleAccent,
    body: l.onboardingSplitBody(l.appTitle),
  ),
];
