import 'package:ek_shathe_mobile/core/router/app_router.dart';
import 'package:ek_shathe_mobile/core/router/app_routes.dart';
import 'package:ek_shathe_mobile/features/splash/presentation/riverpod/splash_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const signedOut = SplashReady(isLoggedIn: false);
  const signedIn = SplashReady(isLoggedIn: true);

  test('signed-out users can open every password reset screen', () {
    for (final path in [
      AppRoutePaths.forgotPassword,
      AppRoutePaths.resetCode,
      AppRoutePaths.resetPassword,
    ]) {
      expect(authRedirect(path, signedOut, const AsyncData(false)), isNull);
    }
  });

  test('signed-in users are sent away from reset screens', () {
    expect(
      authRedirect(
        AppRoutePaths.resetPassword,
        signedIn,
        const AsyncData(true),
      ),
      AppRoutePaths.discover,
    );
  });

  test('reset path builders encode the email', () {
    expect(
      AppRoutePaths.resetCodePath('a+b@x.com'),
      '/forgot-password/verify?email=a%2Bb%40x.com',
    );
    expect(AppRoutePaths.forgotPasswordPath(''), '/forgot-password');
    expect(AppRoutePaths.loginPath(email: 'a@x.com'), '/login?email=a%40x.com');
  });
}
