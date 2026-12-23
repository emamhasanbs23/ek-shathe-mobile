import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/theme/app_palette.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/surface_roles.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:ek_shathe_mobile/features/weather/domain/weather_snapshot.dart';
import 'package:ek_shathe_mobile/features/weather/presentation/riverpod/weather_providers.dart';
import 'package:ek_shathe_mobile/features/weather/presentation/widgets/weather_mood.dart';
import 'package:ek_shathe_mobile/l10n/generated/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

/// Today's weather where the user is: place, a large temperature, the sky as
/// an icon in a soft circle, a short tip for the day, and feels like,
/// humidity and wind in small tiles. The card's colors and its moving
/// background (stars, rain, clouds...) follow the sky; see [WeatherMood].
/// A matching placeholder while loading, a retry card on failure.
class WeatherCard extends ConsumerWidget {
  const WeatherCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final languageCode = Localizations.localeOf(context).languageCode;
    final weather = ref.watch(currentWeatherProvider(languageCode));

    final Widget child;
    if (weather.value case final snapshot?) {
      child = _WeatherContent(key: const ValueKey('data'), weather: snapshot);
    } else if (weather.hasError) {
      child = _WeatherError(
        key: const ValueKey('error'),
        onRetry: () => ref.invalidate(currentWeatherProvider(languageCode)),
      );
    } else {
      child = const _WeatherLoading(key: ValueKey('loading'));
    }

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 350),
      switchInCurve: Curves.easeOutCubic,
      child: child,
    );
  }
}

/// Colors for the loading and error cards (the loaded card takes its
/// colors from [WeatherMood]).
abstract final class _WeatherColors {
  static Color skyCircle(BuildContext context) => context.isDarkMode
      ? Colors.white.withValues(alpha: 0.08)
      : const Color(0xFFE8EAF6);

  static Color skyIcon(BuildContext context) =>
      context.isDarkMode ? const Color(0xFFC3CCE6) : const Color(0xFF1F2A5C);
}

String _degrees(double value) => '${value.round()}°';

String _conditionLabel(AppLocalizations l, WeatherCondition c) => switch (c) {
  WeatherCondition.clear => l.weatherClear,
  WeatherCondition.partlyCloudy => l.weatherPartlyCloudy,
  WeatherCondition.cloudy => l.weatherCloudy,
  WeatherCondition.fog => l.weatherFog,
  WeatherCondition.drizzle => l.weatherDrizzle,
  WeatherCondition.rain => l.weatherRain,
  WeatherCondition.snow => l.weatherSnow,
  WeatherCondition.thunderstorm => l.weatherThunderstorm,
};

/// Icon for the sky right now; its color comes from the [WeatherMood].
IconData _skyIcon(WeatherSnapshot w) => switch (w.condition) {
  WeatherCondition.clear when w.isDay => Icons.wb_sunny_rounded,
  WeatherCondition.clear => Icons.nightlight_round,
  WeatherCondition.partlyCloudy when w.isDay => Icons.wb_cloudy_rounded,
  WeatherCondition.partlyCloudy => Icons.nights_stay_rounded,
  WeatherCondition.cloudy => Icons.cloud_rounded,
  WeatherCondition.fog => Icons.foggy,
  WeatherCondition.drizzle || WeatherCondition.rain => Icons.umbrella_rounded,
  WeatherCondition.snow => Icons.ac_unit_rounded,
  WeatherCondition.thunderstorm => Icons.thunderstorm_rounded,
};

/// A short tip for the day, with its icon: the sky first, then heat or
/// cold, then the plain clear or cloudy advice.
(IconData, String) _tip(AppLocalizations l, WeatherSnapshot w) {
  final low = _degrees(w.low);
  return switch (w.condition) {
    WeatherCondition.thunderstorm => (
      Icons.thunderstorm_rounded,
      l.weatherTipStorm,
    ),
    WeatherCondition.rain ||
    WeatherCondition.drizzle => (Icons.umbrella_rounded, l.weatherTipRain(low)),
    WeatherCondition.snow => (Icons.ac_unit_rounded, l.weatherTipSnow(low)),
    WeatherCondition.fog => (Icons.visibility_rounded, l.weatherTipFog(low)),
    _ when w.isDay && w.temperature >= 32 => (
      Icons.water_drop_rounded,
      l.weatherTipHot,
    ),
    _ when w.temperature <= 12 => (
      Icons.checkroom_rounded,
      l.weatherTipCold(low),
    ),
    WeatherCondition.clear when w.isDay => (
      Icons.wb_sunny_rounded,
      l.weatherTipClearDay(low),
    ),
    WeatherCondition.clear => (
      Icons.nightlight_round,
      l.weatherTipClearNight(low),
    ),
    _ => (Icons.light_mode_rounded, l.weatherTipCloudy(low)),
  };
}

/// White rounded card with a hairline border and a soft shadow, shared by
/// every state.
class _CardShell extends StatelessWidget {
  const _CardShell({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(20.r, 18.r, 20.r, 18.r),
      decoration: BoxDecoration(
        color: context.raisedSurface,
        borderRadius: BorderRadius.circular(26.r),
        border: Border.all(
          color: context.color.outlineVariant.withValues(alpha: 0.4),
        ),
        // boxShadow: [
        //   BoxShadow(
        //     color: const Color(0xFF1B2B5E).withValues(alpha: 0.08),
        //     blurRadius: 24,
        //     offset: const Offset(0, 10),
        //   ),
        // ],
      ),
      child: child,
    );
  }
}

class _WeatherContent extends StatefulWidget {
  const _WeatherContent({required this.weather, super.key});

  final WeatherSnapshot weather;

  @override
  State<_WeatherContent> createState() => _WeatherContentState();
}

class _WeatherContentState extends State<_WeatherContent>
    with SingleTickerProviderStateMixin {
  /// Drives the background effect (rain, stars, clouds...).
  late final _loop = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 6),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Respect Reduce Motion: show the scene, but hold it still.
    if (MediaQuery.disableAnimationsOf(context)) {
      _loop
        ..stop()
        ..value = 0.3;
    } else if (!_loop.isAnimating) {
      _loop.repeat();
    }
  }

  @override
  void dispose() {
    _loop.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.language;
    final text = context.textStyle;
    final w = widget.weather;
    final mood = WeatherMood.of(w, darkTheme: context.isDarkMode);
    final place = w.placeName ?? l.weatherYourArea;
    final condition = _conditionLabel(l, w.condition);
    final highLow = l.weatherHighLow(_degrees(w.high), _degrees(w.low));
    final (tipIcon, tipText) = _tip(l, w);
    final summary = l.weatherSummary(
      place,
      _degrees(w.temperature),
      condition,
      _degrees(w.high),
      _degrees(w.low),
    );
    final radius = BorderRadius.circular(26.r);

    return Semantics(
      container: true,
      label: '$summary $tipText',
      excludeSemantics: true,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 500),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: mood.gradient,
          ),
          borderRadius: radius,
          border: Border.all(color: mood.cardBorder),
          boxShadow: [
            BoxShadow(
              color: mood.shadow,
              blurRadius: 24,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: radius,
          child: Stack(
            children: [
              Positioned.fill(
                child: IgnorePointer(
                  child: RepaintBoundary(
                    child: AnimatedBuilder(
                      animation: _loop,
                      builder: (context, _) => CustomPaint(
                        painter: SkyDecorPainter(mood: mood, t: _loop.value),
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(20.r, 18.r, 20.r, 18.r),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Place · Now
                              Row(
                                children: [
                                  Icon(
                                    Icons.location_on_rounded,
                                    size: 15.r,
                                    color: AppPalette.accent,
                                  ),
                                  SizedBox(width: 4.r),
                                  Flexible(
                                    child: Text(
                                      '$place · ${l.weatherNow}',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: text.labelLarge.copyWith(
                                        color: mood.muted,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Text(
                                _degrees(w.temperature),
                                style: text.displayMedium.copyWith(
                                  color: mood.ink,
                                  fontWeight: FontWeight.w800,
                                  height: 1.1,
                                  letterSpacing: -2,
                                ),
                              ),
                              // Clear sky · H 24° L 14°
                              Text.rich(
                                TextSpan(
                                  children: [
                                    TextSpan(
                                      text: condition,
                                      style: TextStyle(
                                        color: mood.strong,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    TextSpan(
                                      text: ' · $highLow',
                                      style: TextStyle(
                                        color: mood.muted,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: text.titleSmall,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: AppSize.spaceMd),
                        _SkyBadge(weather: w, mood: mood),
                      ],
                    ),
                    SizedBox(height: 16.r),
                    _TipBox(icon: tipIcon, text: tipText, mood: mood),
                    SizedBox(height: 12.r),
                    Row(
                      children: [
                        Expanded(
                          child: _Stat(
                            label: l.weatherFeelsLike,
                            value: _degrees(w.feelsLike),
                            mood: mood,
                          ),
                        ),
                        SizedBox(width: 8.r),
                        Expanded(
                          child: _Stat(
                            label: l.weatherHumidity,
                            value: '${w.humidity}%',
                            mood: mood,
                          ),
                        ),
                        SizedBox(width: 8.r),
                        Expanded(
                          child: _Stat(
                            label: l.weatherWind,
                            value: l.weatherWindValue(w.windKmh.round()),
                            mood: mood,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The sky icon in a soft circle, with a small orange dot on its edge.
class _SkyBadge extends StatelessWidget {
  const _SkyBadge({required this.weather, required this.mood});

  final WeatherSnapshot weather;
  final WeatherMood mood;

  @override
  Widget build(BuildContext context) {
    final size = 96.r;
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        children: [
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                color: mood.circle,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Icon(_skyIcon(weather), size: 48.r, color: mood.accent),
            ),
          ),
          Positioned(
            top: 10.r,
            right: 12.r,
            child: Container(
              width: 8.r,
              height: 8.r,
              decoration: const BoxDecoration(
                color: AppPalette.accent,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Soft box with the day's tip, tinted to the mood.
class _TipBox extends StatelessWidget {
  const _TipBox({required this.icon, required this.text, required this.mood});

  final IconData icon;
  final String text;
  final WeatherMood mood;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.r, vertical: 12.r),
      decoration: BoxDecoration(
        color: mood.tipBackground,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: mood.tipBorder),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(top: 1.r),
            child: Icon(icon, size: 18.r, color: mood.accent),
          ),
          SizedBox(width: 10.r),
          Expanded(
            child: Text(
              text,
              style: context.textStyle.bodyMedium.copyWith(
                color: mood.tipText,
                fontWeight: FontWeight.w600,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// One of the three small figure tiles at the bottom.
class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value, required this.mood});

  final String label;
  final String value;
  final WeatherMood mood;

  @override
  Widget build(BuildContext context) {
    final text = context.textStyle;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.r, vertical: 10.r),
      decoration: BoxDecoration(
        color: mood.tile,
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: text.labelSmall.copyWith(
              color: mood.muted,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 2.r),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: text.titleSmall.copyWith(
              color: mood.ink,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

/// Same shape as the loaded card, with soft pulsing bars.
class _WeatherLoading extends StatefulWidget {
  const _WeatherLoading({super.key});

  @override
  State<_WeatherLoading> createState() => _WeatherLoadingState();
}

class _WeatherLoadingState extends State<_WeatherLoading>
    with SingleTickerProviderStateMixin {
  late final _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
    lowerBound: 0.05,
    upperBound: 0.12,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Respect Reduce Motion: hold still instead of pulsing.
    if (MediaQuery.disableAnimationsOf(context)) {
      _pulse.stop();
    } else if (!_pulse.isAnimating) {
      _pulse.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final base = context.color.textPrimary;
    Widget bar(double width, double height, {double radius = 8}) =>
        AnimatedBuilder(
          animation: _pulse,
          builder: (context, _) => Container(
            width: width,
            height: height,
            decoration: BoxDecoration(
              color: base.withValues(alpha: _pulse.value),
              borderRadius: BorderRadius.circular(radius.r),
            ),
          ),
        );

    return Semantics(
      label: context.language.weatherLoading,
      child: _CardShell(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      bar(110.r, 14.r),
                      SizedBox(height: 10.r),
                      bar(90.r, 48.r),
                      SizedBox(height: 10.r),
                      bar(150.r, 14.r),
                    ],
                  ),
                ),
                bar(96.r, 96.r, radius: 48),
              ],
            ),
            SizedBox(height: 16.r),
            bar(double.infinity, 54.r, radius: 16),
            SizedBox(height: 12.r),
            bar(double.infinity, 52.r, radius: 14),
          ],
        ),
      ),
    );
  }
}

class _WeatherError extends StatelessWidget {
  const _WeatherError({required this.onRetry, super.key});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l = context.language;
    final text = context.textStyle;
    final colors = context.color;
    return _CardShell(
      child: Row(
        children: [
          Container(
            width: 48.r,
            height: 48.r,
            decoration: BoxDecoration(
              color: _WeatherColors.skyCircle(context),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.cloud_off_rounded,
              size: 24.r,
              color: _WeatherColors.skyIcon(context),
            ),
          ),
          SizedBox(width: AppSize.spaceMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l.weatherUnavailable,
                  style: text.titleSmall.copyWith(
                    color: colors.textPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  l.weatherUnavailableBody,
                  style: text.bodySmall.copyWith(color: colors.textSecondary),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: onRetry,
            style: TextButton.styleFrom(foregroundColor: AppPalette.accent),
            child: Text(l.connectivityRetry),
          ),
        ],
      ),
    );
  }
}
