import 'package:ek_shathe_mobile/core/theme/app_theme.dart';
import 'package:ek_shathe_mobile/features/weather/domain/weather_snapshot.dart';
import 'package:ek_shathe_mobile/features/weather/presentation/riverpod/weather_providers.dart';
import 'package:ek_shathe_mobile/features/weather/presentation/widgets/weather_card.dart';
import 'package:ek_shathe_mobile/features/weather/presentation/widgets/weather_mood.dart';
import 'package:ek_shathe_mobile/l10n/generated/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

WeatherSnapshot _snapshot(WeatherCondition condition, {required bool isDay}) =>
    WeatherSnapshot(
      placeName: 'Dhaka',
      temperature: 20,
      feelsLike: 21,
      high: 24,
      low: 14,
      humidity: 75,
      windKmh: 5,
      condition: condition,
      isDay: isDay,
    );

void main() {
  test('night and storms get a dark card, daytime sun a light one', () {
    WeatherMood mood(WeatherCondition c, {bool isDay = true}) =>
        WeatherMood.of(_snapshot(c, isDay: isDay), darkTheme: false);

    expect(mood(WeatherCondition.clear).isDark, isFalse);
    expect(mood(WeatherCondition.clear).decor, SkyDecor.sunGlow);
    expect(mood(WeatherCondition.clear, isDay: false).isDark, isTrue);
    expect(mood(WeatherCondition.clear, isDay: false).decor, SkyDecor.stars);
    expect(mood(WeatherCondition.rain).decor, SkyDecor.rain);
    expect(mood(WeatherCondition.thunderstorm).isDark, isTrue);
    expect(mood(WeatherCondition.cloudy).decor, SkyDecor.clouds);
    expect(
      WeatherMood.of(
        _snapshot(WeatherCondition.clear, isDay: true),
        darkTheme: true,
      ).isDark,
      isTrue,
    );
  });

  for (final condition in WeatherCondition.values) {
    for (final isDay in [true, false]) {
      for (final dark in [false, true]) {
        testWidgets('renders ${condition.name} ${isDay ? 'day' : 'night'}'
            '${dark ? ' (dark theme)' : ''}', (tester) async {
          tester.view
            ..physicalSize = const Size(412, 900)
            ..devicePixelRatio = 1;
          addTearDown(tester.view.reset);

          await tester.pumpWidget(
            ProviderScope(
              overrides: [
                currentWeatherProvider('en').overrideWith(
                  (ref) async => _snapshot(condition, isDay: isDay),
                ),
              ],
              child: ScreenUtilInit(
                designSize: const Size(412, 900),
                builder: (_, _) => MaterialApp(
                  theme: dark ? AppTheme.dark() : AppTheme.light(),
                  localizationsDelegates:
                      AppLocalizations.localizationsDelegates,
                  supportedLocales: AppLocalizations.supportedLocales,
                  home: const Scaffold(
                    body: Padding(
                      padding: EdgeInsets.all(16),
                      child: WeatherCard(),
                    ),
                  ),
                ),
              ),
            ),
          );
          // The background loops forever, so pump frames instead of
          // settling.
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 400));
          await tester.pump(const Duration(seconds: 2));

          expect(tester.takeException(), isNull);
          expect(find.text('20°'), findsOneWidget);
        });
      }
    }
  }
}
