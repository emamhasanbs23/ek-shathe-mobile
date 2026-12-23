import 'dart:math' as math;

import 'package:ek_shathe_mobile/core/theme/app_palette.dart';
import 'package:ek_shathe_mobile/features/weather/domain/weather_snapshot.dart';
import 'package:material_ui/material_ui.dart';

/// What moves in the background of the weather card.
enum SkyDecor { sunGlow, stars, clouds, rain, storm, snow, fog }

/// The look of the weather card for the current sky: background gradient,
/// text and accent colors, and the background effect.
///
/// Light moods (sunny, cloudy, rainy, snowy, misty daytime) keep the airy
/// white-ish card; night, storms and the app's dark theme use deep tinted
/// backgrounds with light text.
@immutable
class WeatherMood {
  const WeatherMood({
    required this.gradient,
    required this.isDark,
    required this.accent,
    required this.circle,
    required this.tipText,
    required this.decor,
  });

  /// Picks the mood for [w]. Night (and storms) always get a dark card; the
  /// app's dark theme does too, so the card never glows white there.
  factory WeatherMood.of(WeatherSnapshot w, {required bool darkTheme}) {
    final night = !w.isDay;
    final dark = night || darkTheme;
    return switch (w.condition) {
      WeatherCondition.thunderstorm => _storm,
      WeatherCondition.clear when night => _clearNight,
      WeatherCondition.clear => dark ? _clearDayDark : _sunny,
      WeatherCondition.partlyCloudy ||
      WeatherCondition.cloudy => dark ? _cloudyNight : _cloudyDay,
      WeatherCondition.drizzle ||
      WeatherCondition.rain => dark ? _rainNight : _rainDay,
      WeatherCondition.snow => dark ? _snowNight : _snowDay,
      WeatherCondition.fog => dark ? _fogNight : _fogDay,
    };
  }

  /// Top-left to bottom-right background.
  final List<Color> gradient;

  /// Light text on a dark background when true.
  final bool isDark;

  /// Sky icon, tip icon and background effect color.
  final Color accent;

  /// Circle behind the sky icon.
  final Color circle;

  final Color tipText;
  final SkyDecor decor;

  static const _darkInk = Color(0xFF0F1A3D);

  /// Big temperature and stat values.
  Color get ink => isDark ? Colors.white : _darkInk;

  /// Place line, high/low, stat labels.
  Color get muted =>
      isDark ? Colors.white.withValues(alpha: 0.72) : const Color(0xFF5C6478);

  /// Condition label ("Clear sky").
  Color get strong =>
      isDark ? Colors.white.withValues(alpha: 0.92) : const Color(0xFF1F2A44);

  Color get tile => isDark
      ? Colors.white.withValues(alpha: 0.09)
      : Colors.white.withValues(alpha: 0.7);

  Color get tipBackground => isDark
      ? Colors.white.withValues(alpha: 0.09)
      : Colors.white.withValues(alpha: 0.72);

  Color get tipBorder => isDark
      ? Colors.white.withValues(alpha: 0.10)
      : accent.withValues(alpha: 0.22);

  Color get cardBorder => isDark
      ? Colors.white.withValues(alpha: 0.08)
      : Colors.black.withValues(alpha: 0.06);

  Color get shadow =>
      (isDark ? gradient.last : accent).withValues(alpha: isDark ? 0.30 : 0.14);

  // ── Light moods ───────────────────────────────────────────────────────────

  static const _sunny = WeatherMood(
    gradient: [Color(0xFFFFEFD6), Color(0xFFFFFBF4)],
    isDark: false,
    accent: AppPalette.accent,
    circle: Color(0xFFFFE2BF),
    tipText: Color(0xFF7A3510),
    decor: SkyDecor.sunGlow,
  );

  static const _cloudyDay = WeatherMood(
    gradient: [Color(0xFFDDE9F8), Color(0xFFF6F9FE)],
    isDark: false,
    accent: Color(0xFF4F6F9C),
    circle: Color(0xFFD0DFF2),
    tipText: Color(0xFF2E4566),
    decor: SkyDecor.clouds,
  );

  static const _rainDay = WeatherMood(
    gradient: [Color(0xFFCCDAE8), Color(0xFFEAF0F6)],
    isDark: false,
    accent: Color(0xFF2F6497),
    circle: Color(0xFFC0D2E5),
    tipText: Color(0xFF22476B),
    decor: SkyDecor.rain,
  );

  static const _snowDay = WeatherMood(
    gradient: [Color(0xFFE3F1FA), Color(0xFFFFFFFF)],
    isDark: false,
    accent: Color(0xFF4C93BC),
    circle: Color(0xFFD2E8F5),
    tipText: Color(0xFF245A78),
    decor: SkyDecor.snow,
  );

  static const _fogDay = WeatherMood(
    gradient: [Color(0xFFE4E7EB), Color(0xFFF7F8F9)],
    isDark: false,
    accent: Color(0xFF6B7584),
    circle: Color(0xFFD8DCE2),
    tipText: Color(0xFF3E4652),
    decor: SkyDecor.fog,
  );

  // ── Dark moods ────────────────────────────────────────────────────────────

  static const _clearNight = WeatherMood(
    gradient: [Color(0xFF121A45), Color(0xFF2B3680)],
    isDark: true,
    accent: Color(0xFFF6E3A1),
    circle: Color(0x1FFFFFFF),
    tipText: Colors.white,
    decor: SkyDecor.stars,
  );

  /// A clear day while the app is in dark theme: warm dusk tones.
  static const _clearDayDark = WeatherMood(
    gradient: [Color(0xFF3A2614), Color(0xFF1E1A2E)],
    isDark: true,
    accent: Color(0xFFFF9A3C),
    circle: Color(0x1FFFFFFF),
    tipText: Colors.white,
    decor: SkyDecor.sunGlow,
  );

  static const _cloudyNight = WeatherMood(
    gradient: [Color(0xFF1C2436), Color(0xFF39455E)],
    isDark: true,
    accent: Color(0xFFC3CCE0),
    circle: Color(0x1AFFFFFF),
    tipText: Colors.white,
    decor: SkyDecor.clouds,
  );

  static const _rainNight = WeatherMood(
    gradient: [Color(0xFF14213A), Color(0xFF2A4163)],
    isDark: true,
    accent: Color(0xFF8DB8E6),
    circle: Color(0x1AFFFFFF),
    tipText: Colors.white,
    decor: SkyDecor.rain,
  );

  static const _storm = WeatherMood(
    gradient: [Color(0xFF1D1830), Color(0xFF3F3466)],
    isDark: true,
    accent: Color(0xFFFFD54F),
    circle: Color(0x1AFFFFFF),
    tipText: Colors.white,
    decor: SkyDecor.storm,
  );

  static const _snowNight = WeatherMood(
    gradient: [Color(0xFF172838), Color(0xFF2E4B63)],
    isDark: true,
    accent: Color(0xFFBFE3F5),
    circle: Color(0x1AFFFFFF),
    tipText: Colors.white,
    decor: SkyDecor.snow,
  );

  static const _fogNight = WeatherMood(
    gradient: [Color(0xFF20242B), Color(0xFF3A404B)],
    isDark: true,
    accent: Color(0xFFC8CDD5),
    circle: Color(0x1AFFFFFF),
    tipText: Colors.white,
    decor: SkyDecor.fog,
  );
}

/// Paints the background effect for a [WeatherMood]: a warm glow, twinkling
/// stars, drifting clouds, falling rain or snow, or bands of mist. [t] runs
/// 0 → 1 in a loop; with it held at a fixed value the scene stands still.
class SkyDecorPainter extends CustomPainter {
  SkyDecorPainter({required this.mood, required this.t});

  final WeatherMood mood;
  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    switch (mood.decor) {
      case SkyDecor.sunGlow:
        _sunGlow(canvas, size);
      case SkyDecor.stars:
        _stars(canvas, size);
      case SkyDecor.clouds:
        _clouds(canvas, size);
      case SkyDecor.rain:
        _rain(canvas, size, count: 26, alpha: mood.isDark ? 0.28 : 0.22);
      case SkyDecor.storm:
        _rain(canvas, size, count: 34, alpha: 0.24);
        _flash(canvas, size);
      case SkyDecor.snow:
        _snow(canvas, size);
      case SkyDecor.fog:
        _fog(canvas, size);
    }
  }

  /// Stable pseudo-random numbers so the scene is the same every frame.
  static double _rand(int i, int salt) {
    final v = math.sin(i * 12.9898 + salt * 78.233) * 43758.5453;
    return v - v.floorToDouble();
  }

  void _sunGlow(Canvas canvas, Size size) {
    final pulse = 1 + 0.06 * math.sin(t * 2 * math.pi);
    final center = Offset(size.width * 0.86, size.height * 0.12);
    final radius = size.width * 0.55 * pulse;
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..shader = RadialGradient(
          colors: [
            mood.accent.withValues(alpha: mood.isDark ? 0.30 : 0.26),
            mood.accent.withValues(alpha: 0),
          ],
        ).createShader(Rect.fromCircle(center: center, radius: radius)),
    );
  }

  void _stars(Canvas canvas, Size size) {
    final paint = Paint();
    for (var i = 0; i < 26; i++) {
      final x = _rand(i, 1) * size.width;
      // Keep most stars in the upper part, away from the tiles.
      final y = _rand(i, 2) * size.height * 0.62;
      final r = 0.6 + _rand(i, 3) * 1.3;
      final phase = _rand(i, 4) * 2 * math.pi;
      final twinkle =
          0.35 + 0.65 * (0.5 + 0.5 * math.sin(t * 2 * math.pi + phase));
      paint.color = Colors.white.withValues(alpha: 0.75 * twinkle);
      canvas.drawCircle(Offset(x, y), r, paint);
    }
  }

  void _clouds(Canvas canvas, Size size) {
    final color = mood.isDark
        ? Colors.white.withValues(alpha: 0.06)
        : Colors.white.withValues(alpha: 0.75);
    final paint = Paint()
      ..color = color
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10);
    void cloud(double cx, double cy, double w) {
      final rect = Rect.fromCenter(
        center: Offset(cx, cy),
        width: w,
        height: w * 0.42,
      );
      canvas
        ..drawRRect(RRect.fromRectAndRadius(rect, Radius.circular(w)), paint)
        ..drawCircle(Offset(cx - w * 0.12, cy - w * 0.16), w * 0.22, paint)
        ..drawCircle(Offset(cx + w * 0.14, cy - w * 0.12), w * 0.17, paint);
    }

    final drift = t * size.width;
    double wrap(double x, double w) =>
        (x % (size.width + w * 2)) - w; // re-enter from the left
    cloud(wrap(size.width * 0.55 + drift * 0.5, 160), size.height * 0.14, 160);
    cloud(wrap(size.width * 0.05 + drift * 0.3, 120), size.height * 0.48, 120);
    cloud(wrap(size.width * 0.75 + drift * 0.4, 140), size.height * 0.62, 140);
  }

  void _rain(
    Canvas canvas,
    Size size, {
    required int count,
    required double alpha,
  }) {
    final paint = Paint()
      ..color = mood.accent.withValues(alpha: alpha)
      ..strokeWidth = 1.4
      ..strokeCap = StrokeCap.round;
    const slant = 0.25;
    for (var i = 0; i < count; i++) {
      final len = 10 + _rand(i, 5) * 10;
      final speed = 0.8 + _rand(i, 6) * 0.6;
      final travel = size.height + len;
      final y = ((_rand(i, 7) + t * speed) % 1) * travel - len;
      final x = _rand(i, 8) * (size.width + 30) - y * slant;
      canvas.drawLine(Offset(x, y), Offset(x - len * slant, y + len), paint);
    }
  }

  void _flash(Canvas canvas, Size size) {
    // A brief brightening once per loop, like distant lightning.
    final p = (t * 1.0) % 1;
    final strength = p < 0.04
        ? p / 0.04
        : p < 0.10
        ? 1 - (p - 0.04) / 0.06
        : 0.0;
    if (strength <= 0) return;
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = Colors.white.withValues(alpha: 0.10 * strength),
    );
  }

  void _snow(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = (mood.isDark ? Colors.white : mood.accent).withValues(
        alpha: mood.isDark ? 0.55 : 0.35,
      );
    for (var i = 0; i < 30; i++) {
      final r = 1.2 + _rand(i, 9) * 2;
      final speed = 0.4 + _rand(i, 10) * 0.4;
      final y = ((_rand(i, 11) + t * speed) % 1) * (size.height + 8) - 4;
      final sway = math.sin((t * 2 + _rand(i, 12)) * 2 * math.pi) * 6;
      final x = _rand(i, 13) * size.width + sway;
      canvas.drawCircle(Offset(x, y), r, paint);
    }
  }

  void _fog(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: mood.isDark ? 0.06 : 0.55)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 12);
    for (var i = 0; i < 4; i++) {
      final y = size.height * (0.15 + i * 0.22);
      final shift = math.sin((t + i * 0.25) * 2 * math.pi) * 24;
      final rect = Rect.fromLTWH(
        -40 + shift + (i.isEven ? 0 : 40),
        y,
        size.width * 0.9,
        14,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, const Radius.circular(10)),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(SkyDecorPainter old) => old.t != t || old.mood != mood;
}
