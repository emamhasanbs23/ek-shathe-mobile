import 'dart:convert';
import 'dart:ui';

import 'package:dio/dio.dart';
import 'package:ek_shathe_mobile/app.dart';
import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/network/dio_client.dart';
import 'package:ek_shathe_mobile/core/router/app_router.dart';
import 'package:ek_shathe_mobile/core/session/session_expired.dart';
import 'package:ek_shathe_mobile/core/router/app_routes.dart';
import 'package:ek_shathe_mobile/features/auth/domain/entities/auth_user.dart';
import 'package:ek_shathe_mobile/features/auth/domain/repositories/auth_repository.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/riverpod/auth_providers.dart';
import 'package:ek_shathe_mobile/features/splash/presentation/riverpod/splash_providers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';

class _FakeAuth implements AuthRepository {
  bool signedIn = true;

  @override
  Future<bool> isAuthenticated() async {
    // Real impl reads secure storage, so the provider is briefly loading.
    await Future<void>.delayed(const Duration(milliseconds: 80));
    return signedIn;
  }

  @override
  Future<Either<Failure, void>> logout() async {
    signedIn = false;
    return const Right(null);
  }

  @override
  Future<Either<Failure, AuthUser?>> getCurrentUser() async =>
      Right(signedIn ? const AuthUser(id: '1', email: 'a@x.com') : null);

  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError();
}

/// Answers every request with an empty success list, after a short delay.
class _EmptyAdapter implements HttpClientAdapter {
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<dynamic>? cancelFuture,
  ) async {
    await Future<void>.delayed(const Duration(milliseconds: 30));
    return ResponseBody.fromString(
      jsonEncode({'success': true, 'data': <dynamic>[]}),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

class _ReadySplash extends SplashController {
  @override
  SplashState build() => const SplashReady(isLoggedIn: true);
}

void main() {
  testWidgets('logging out from the profile tab does not throw', (
    tester,
  ) async {
    tester.view
      ..physicalSize = const Size(1080, 2400)
      ..devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    final errors = <String>[];
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) => errors.add(d.exceptionAsString());
    addTearDown(() => FlutterError.onError = prevOnError);

    final auth = _FakeAuth();
    final dio = Dio()..httpClientAdapter = _EmptyAdapter();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authRepositoryProvider.overrideWithValue(auth),
          dioProvider.overrideWithValue(dio),
          splashControllerProvider.overrideWith(_ReadySplash.new),
        ],
        child: const App(),
      ),
    );
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump(const Duration(milliseconds: 500));

    final container = ProviderScope.containerOf(
      tester.element(find.byType(App)),
    );
    final router = container.read(appRouterProvider);

    final visited = <String>[];
    router.routerDelegate.addListener(
      () => visited.add(router.routerDelegate.currentConfiguration.uri.path),
    );
    router.go(AppRoutePaths.myProfile);
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump(const Duration(milliseconds: 500));

    // Same sequence as the Profile screen's Log out action (the router
    // redirects to sign-in by itself).
    final logout = container.read(logoutControllerProvider)();
    for (var i = 0; i < 5; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
    await logout;
    // A late 401 from an in-flight request marks the session expired.
    container.read(sessionExpiredProvider.notifier).markExpired();
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }

    final fatal = errors.where(
      (e) =>
          e.contains('GlobalKey') ||
          e.contains('mutated') ||
          e.contains('_FocusInheritedScope') ||
          e.contains('Assertion'),
    );
    expect(fatal, isEmpty);
    // Never bounces back into the signed-in shell while auth reloads.
    expect(visited, [AppRoutePaths.myProfile, AppRoutePaths.login]);
    expect(
      router.routerDelegate.currentConfiguration.uri.path,
      AppRoutePaths.login,
    );
  });
}
