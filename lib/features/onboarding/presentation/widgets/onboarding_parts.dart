import 'dart:math' as math;

import 'package:ek_shathe_mobile/core/theme/app_palette.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:ek_shathe_mobile/core/widgets/decorative_rings.dart';
import 'package:ek_shathe_mobile/features/onboarding/presentation/onboarding_content.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

/// Full-bleed network photo. Shows [tint] while loading or on failure, and
/// fades the photo in once it arrives. Decorative: the card's text carries
/// the meaning, so screen readers skip it.
class OnboardingPhoto extends StatelessWidget {
  const OnboardingPhoto({required this.url, required this.tint, super.key});

  final String url;
  final Color tint;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: tint,
      child: Image.network(
        url,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
        excludeFromSemantics: true,
        frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
          if (wasSynchronouslyLoaded) return child;
          return AnimatedOpacity(
            opacity: frame == null ? 0 : 1,
            duration: const Duration(milliseconds: 350),
            curve: Curves.easeOut,
            child: child,
          );
        },
        errorBuilder: (_, _, _) => const SizedBox.shrink(),
      ),
    );
  }
}

/// One onboarding page: the photo fills the space above [card] and runs a
/// little way *under* the card's top edge, so the rounded corners sit on the
/// photo instead of on the page background. The photo is not full screen;
/// it is sized to the visible area, so it is framed on what you can see.
/// [overlay] (e.g. the logo) is drawn on top of the photo.
class OnboardingScene extends StatelessWidget {
  const OnboardingScene({
    required this.url,
    required this.tint,
    required this.card,
    this.overlay,
    super.key,
  });

  final String url;
  final Color tint;
  final Widget card;
  final Widget? overlay;

  /// How far the photo continues below the top of the card.
  static double get photoOverlap => 40.r;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  // Negative bottom: extends under the card, which is
                  // painted after it and covers the extra part.
                  Positioned(
                    left: 0,
                    right: 0,
                    top: 0,
                    bottom: -photoOverlap,
                    child: OnboardingPhoto(url: url, tint: tint),
                  ),
                ],
              ),
            ),
            card,
          ],
        ),
        ?overlay,
      ],
    );
  }
}

/// Navy bottom card with rounded top corners and a faint ring. At least
/// [minHeightFactor] of the screen tall, taller if its content needs it;
/// [child] may use a [Spacer] to push items to the bottom.
class OnboardingCard extends StatelessWidget {
  const OnboardingCard({
    required this.child,
    this.minHeightFactor = 0.415,
    super.key,
  });

  final Widget child;
  final double minHeightFactor;

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.sizeOf(context).height;
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final radius = Radius.circular(36.r);

    return ClipRRect(
      borderRadius: BorderRadius.vertical(top: radius),
      child: ColoredBox(
        color: OnboardingColors.card(context),
        child: Stack(
          children: [
            Positioned(
              right: -70.r,
              top: -60.r,
              child: DecorativeRing(
                size: 200.r,
                color: Colors.white.withValues(alpha: 0.05),
              ),
            ),
            ConstrainedBox(
              constraints: BoxConstraints(
                minWidth: double.infinity,
                minHeight: screenHeight * minHeightFactor,
              ),
              child: IntrinsicHeight(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    24.r,
                    30.r,
                    24.r,
                    24.r + bottomInset,
                  ),
                  child: child,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// White headline whose last words are in the accent colour.
class OnboardingHeadline extends StatelessWidget {
  const OnboardingHeadline({
    required this.lead,
    required this.accent,
    this.accentOnNewLine = false,
    super.key,
  });

  final String lead;
  final String accent;
  final bool accentOnNewLine;

  @override
  Widget build(BuildContext context) {
    final style = context.textStyle.headlineSmall.copyWith(
      color: Colors.white,
      fontWeight: FontWeight.w800,
      letterSpacing: -0.5,
      height: 1.2,
    );
    return Text.rich(
      TextSpan(
        text: '$lead${accentOnNewLine ? '\n' : ' '}',
        children: [
          TextSpan(
            text: accent,
            style: const TextStyle(color: OnboardingColors.accent),
          ),
        ],
      ),
      style: style,
    );
  }
}

class OnboardingBody extends StatelessWidget {
  const OnboardingBody(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: context.textStyle.bodyLarge.copyWith(
        color: OnboardingColors.body,
        height: 1.45,
      ),
    );
  }
}

/// Round orange "next" button inside a ring that fills as the slides go by.
class OnboardingNextButton extends StatelessWidget {
  const OnboardingNextButton({
    required this.fromProgress,
    required this.progress,
    required this.semanticLabel,
    required this.onPressed,
    super.key,
  });

  final double fromProgress;
  final double progress;
  final String semanticLabel;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final outer = 64.r;
    final inner = 48.r;

    return Semantics(
      button: true,
      label: semanticLabel,
      excludeSemantics: true,
      onTap: onPressed,
      child: SizedBox.square(
        dimension: outer,
        child: Stack(
          alignment: Alignment.center,
          children: [
            TweenAnimationBuilder<double>(
              tween: Tween(begin: fromProgress, end: progress),
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeOutCubic,
              builder: (context, value, _) => CustomPaint(
                size: Size.square(outer),
                painter: _ProgressRingPainter(
                  progress: value,
                  strokeWidth: 2.5.r,
                ),
              ),
            ),
            Material(
              color: OnboardingColors.accent,
              shape: const CircleBorder(),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: onPressed,
                child: SizedBox.square(
                  dimension: inner,
                  child: Icon(
                    Icons.arrow_forward_rounded,
                    size: 20.r,
                    color: AppPalette.brand,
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

class _ProgressRingPainter extends CustomPainter {
  _ProgressRingPainter({required this.progress, required this.strokeWidth});

  final double progress;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = (Offset.zero & size).deflate(strokeWidth / 2);
    final track = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..color = Colors.white.withValues(alpha: 0.15);
    canvas.drawArc(rect, 0, math.pi * 2, false, track);

    if (progress <= 0) return;
    final arc = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..color = OnboardingColors.accent;
    canvas.drawArc(
      rect,
      -math.pi / 2,
      math.pi * 2 * progress.clamp(0, 1),
      false,
      arc,
    );
  }

  @override
  bool shouldRepaint(_ProgressRingPainter old) =>
      old.progress != progress || old.strokeWidth != strokeWidth;
}

/// Small "Skip ›" pill over the photo: a plain translucent navy fill.
class OnboardingSkipButton extends StatelessWidget {
  const OnboardingSkipButton({
    required this.label,
    required this.onPressed,
    super.key,
  });

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFF0F1A3D).withValues(alpha: 0.35),
      shape: const StadiumBorder(),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onPressed,
        child: Container(
          constraints: BoxConstraints(minHeight: 34.r),
          padding: EdgeInsets.only(left: 12.r, right: 6.r),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: context.textStyle.labelMedium.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(width: 1.r),
              Icon(
                Icons.chevron_right_rounded,
                size: 16.r,
                color: Colors.white,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
