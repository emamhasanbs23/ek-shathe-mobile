import 'package:ek_shathe_mobile/core/router/app_router.dart';
import 'package:ek_shathe_mobile/core/router/app_routes.dart';
import 'package:ek_shathe_mobile/features/splash/presentation/riverpod/splash_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const firstLaunch = SplashReady(isLoggedIn: false, showOnboarding: true);
  const returning = SplashReady(isLoggedIn: false);
  const signedIn = SplashReady(isLoggedIn: true, showOnboarding: true);

  test('first launch signed out goes from splash to onboarding', () {
    expect(
      authRedirect(AppRoutePaths.splash, firstLaunch, const AsyncData(false)),
      AppRoutePaths.onboarding,
    );
  });

  test('onboarding already seen goes from splash to sign in', () {
    expect(
      authRedirect(AppRoutePaths.splash, returning, const AsyncData(false)),
      AppRoutePaths.login,
    );
  });

  test('signed-in users skip onboarding', () {
    expect(
      authRedirect(AppRoutePaths.splash, signedIn, const AsyncData(true)),
      AppRoutePaths.discover,
    );
    expect(
      authRedirect(AppRoutePaths.onboarding, signedIn, const AsyncData(true)),
      AppRoutePaths.discover,
    );
  });

  test('signed-out users may stay on onboarding', () {
    expect(
      authRedirect(AppRoutePaths.onboarding, returning, const AsyncData(false)),
      isNull,
    );
  });
}
