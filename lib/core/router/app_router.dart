import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/router/app_routes.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:ek_shathe_mobile/core/widgets/app_button.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/forgot_password_page.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/login_page.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/register_page.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/reset_code_page.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/reset_password_page.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/riverpod/auth_providers.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/verify_email_page.dart';
import 'package:ek_shathe_mobile/features/expenses/presentation/create_expense_page.dart';
import 'package:ek_shathe_mobile/features/expenses/presentation/expense_detail_page.dart';
import 'package:ek_shathe_mobile/features/expenses/presentation/expense_list_page.dart';
import 'package:ek_shathe_mobile/features/home/presentation/home_tab_page.dart';
import 'package:ek_shathe_mobile/features/notifications/presentation/notifications_page.dart';
import 'package:ek_shathe_mobile/features/onboarding/presentation/onboarding_page.dart';
import 'package:ek_shathe_mobile/features/profiles/presentation/profile_page.dart';
import 'package:ek_shathe_mobile/features/settlements/presentation/balances_settlement_page.dart';
import 'package:ek_shathe_mobile/features/splash/presentation/riverpod/splash_providers.dart';
import 'package:ek_shathe_mobile/features/splash/presentation/splash_screen.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/bookmarks_page.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/create_trip_page.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/discover_page.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/my_trips_page.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/trip_detail_page.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/trips_shell.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_router.g.dart';

/// Custom page transition with fade + slide effect.
CustomTransitionPage<T> buildPageWithTransition<T>({
  required BuildContext context,
  required GoRouterState state,
  required Widget child,
  Duration duration = const Duration(milliseconds: 300),
}) {
  return CustomTransitionPage<T>(
    key: state.pageKey,
    child: child,
    transitionDuration: duration,
    reverseTransitionDuration: duration,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curvedAnimation = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOut,
        reverseCurve: Curves.easeIn,
      );

      return FadeTransition(
        opacity: curvedAnimation,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0.05, 0),
            end: Offset.zero,
          ).animate(curvedAnimation),
          child: child,
        ),
      );
    },
  );
}

/// Slide-up page transition for full-screen task flows (e.g. create trip).
CustomTransitionPage<T> buildSlideUpPageTransition<T>({
  required BuildContext context,
  required GoRouterState state,
  required Widget child,
}) {
  return CustomTransitionPage<T>(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 320),
    reverseTransitionDuration: const Duration(milliseconds: 260),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
        reverseCurve: Curves.easeInCubic,
      );
      return SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 1),
          end: Offset.zero,
        ).animate(curved),
        child: child,
      );
    },
  );
}

/// Fade-only page transition for modals and overlays.
CustomTransitionPage<T> buildFadePageTransition<T>({
  required BuildContext context,
  required GoRouterState state,
  required Widget child,
}) {
  return CustomTransitionPage<T>(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 200),
    reverseTransitionDuration: const Duration(milliseconds: 200),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(
        opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
        child: child,
      );
    },
  );
}

@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  final authRefresh = _AuthRefreshNotifier(ref);
  ref.onDispose(authRefresh.dispose);

  return GoRouter(
    initialLocation: AppRoutePaths.splash,
    refreshListenable: authRefresh,
    redirect: (context, state) => authRedirect(
      state.matchedLocation,
      ref.read(splashControllerProvider),
      ref.read(isAuthenticatedProvider),
    ),
    routes: [
      GoRoute(
        path: AppRoutePaths.splash,
        name: AuthRoutes.splash,
        pageBuilder: (context, state) => buildFadePageTransition(
          context: context,
          state: state,
          child: const SplashScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutePaths.onboarding,
        name: AuthRoutes.onboarding,
        pageBuilder: (context, state) => buildFadePageTransition(
          context: context,
          state: state,
          child: const OnboardingPage(),
        ),
      ),
      GoRoute(
        path: AppRoutePaths.login,
        name: AuthRoutes.login,
        pageBuilder: (context, state) => buildPageWithTransition(
          context: context,
          state: state,
          child: LoginPage(prefillEmail: state.uri.queryParameters['email']),
        ),
      ),
      GoRoute(
        path: AppRoutePaths.register,
        name: AuthRoutes.register,
        pageBuilder: (context, state) => buildPageWithTransition(
          context: context,
          state: state,
          child: const RegisterPage(),
        ),
      ),
      GoRoute(
        path: AppRoutePaths.verifyEmail,
        name: AuthRoutes.verifyEmail,
        pageBuilder: (context, state) {
          final email = state.uri.queryParameters['email'] ?? '';
          return buildPageWithTransition(
            context: context,
            state: state,
            child: email.isEmpty
                ? const UnknownRoutePage(error: 'Missing email')
                : VerifyEmailPage(
                    email: email,
                    resendOnOpen: state.uri.queryParameters['resend'] == '1',
                  ),
          );
        },
      ),
      GoRoute(
        path: AppRoutePaths.forgotPassword,
        name: AuthRoutes.forgotPassword,
        pageBuilder: (context, state) => buildPageWithTransition(
          context: context,
          state: state,
          child: ForgotPasswordPage(
            initialEmail: state.uri.queryParameters['email'],
          ),
        ),
      ),
      GoRoute(
        path: AppRoutePaths.resetCode,
        name: AuthRoutes.resetCode,
        redirect: (_, state) =>
            (state.uri.queryParameters['email'] ?? '').isEmpty
            ? AppRoutePaths.forgotPassword
            : null,
        pageBuilder: (context, state) => buildPageWithTransition(
          context: context,
          state: state,
          child: ResetCodePage(email: state.uri.queryParameters['email']!),
        ),
      ),
      GoRoute(
        path: AppRoutePaths.resetPassword,
        name: AuthRoutes.resetPassword,
        // The token only travels in `extra`; without it, start over.
        redirect: (_, state) => state.extra is ResetPasswordArgs
            ? null
            : AppRoutePaths.forgotPassword,
        pageBuilder: (context, state) => buildPageWithTransition(
          context: context,
          state: state,
          child: ResetPasswordPage(args: state.extra! as ResetPasswordArgs),
        ),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return TripsShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutePaths.home,
                name: HomeRoutes.home,
                pageBuilder: (context, state) => buildFadePageTransition(
                  context: context,
                  state: state,
                  child: const HomeTabPage(),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutePaths.discover,
                name: TripRoutes.discover,
                pageBuilder: (context, state) => buildFadePageTransition(
                  context: context,
                  state: state,
                  child: const DiscoverPage(),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutePaths.myProfile,
                name: TripRoutes.myProfile,
                pageBuilder: (context, state) => buildFadePageTransition(
                  context: context,
                  state: state,
                  child: const ProfilePage(),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutePaths.notifications,
                name: TripRoutes.notifications,
                pageBuilder: (context, state) => buildFadePageTransition(
                  context: context,
                  state: state,
                  child: const NotificationsPage(),
                ),
              ),
            ],
          ),
        ],
      ),
      // Full screen, outside the shell, so the bottom nav is hidden. Must
      // come before tripDetail or `/trips/create` matches `:tripId`.
      GoRoute(
        path: AppRoutePaths.createTrip,
        name: TripRoutes.createTrip,
        pageBuilder: (context, state) => buildSlideUpPageTransition(
          context: context,
          state: state,
          child: const CreateTripPage(),
        ),
      ),
      GoRoute(
        path: AppRoutePaths.myTrips,
        name: TripRoutes.myTrips,
        pageBuilder: (context, state) => buildPageWithTransition(
          context: context,
          state: state,
          child: const MyTripsPage(),
        ),
      ),
      GoRoute(
        path: AppRoutePaths.bookmarks,
        name: TripRoutes.bookmarks,
        pageBuilder: (context, state) => buildPageWithTransition(
          context: context,
          state: state,
          child: const BookmarksPage(),
        ),
      ),
      GoRoute(
        path: AppRoutePaths.userProfile,
        name: TripRoutes.userProfile,
        builder: (context, state) {
          final userId = int.tryParse(state.pathParameters['userId'] ?? '');
          if (userId == null) {
            return const UnknownRoutePage(error: 'Invalid user id');
          }
          return ProfilePage(userId: userId);
        },
      ),
      GoRoute(
        path: AppRoutePaths.tripDetail,
        name: TripRoutes.tripDetail,
        pageBuilder: (context, state) {
          final raw = state.pathParameters['tripId'];
          final tripId = int.tryParse(raw ?? '');
          if (tripId == null) {
            return buildPageWithTransition(
              context: context,
              state: state,
              child: const UnknownRoutePage(error: 'Invalid trip id'),
            );
          }
          return buildPageWithTransition(
            context: context,
            state: state,
            child: TripDetailPage(tripId: tripId),
          );
        },
      ),
      GoRoute(
        path: AppRoutePaths.tripExpenses,
        name: TripRoutes.tripExpenses,
        pageBuilder: (context, state) {
          final tripId = int.tryParse(state.pathParameters['tripId'] ?? '');
          if (tripId == null) {
            return buildPageWithTransition(
              context: context,
              state: state,
              child: const UnknownRoutePage(error: 'Invalid trip id'),
            );
          }
          return buildPageWithTransition(
            context: context,
            state: state,
            child: ExpenseListPage(tripId: tripId),
          );
        },
      ),
      GoRoute(
        path: AppRoutePaths.tripExpenseCreate,
        name: TripRoutes.tripExpenseCreate,
        pageBuilder: (context, state) {
          final tripId = int.tryParse(state.pathParameters['tripId'] ?? '');
          if (tripId == null) {
            return buildPageWithTransition(
              context: context,
              state: state,
              child: const UnknownRoutePage(error: 'Invalid trip id'),
            );
          }
          return buildPageWithTransition(
            context: context,
            state: state,
            child: CreateExpensePage(tripId: tripId),
          );
        },
      ),
      GoRoute(
        path: AppRoutePaths.tripExpenseDetail,
        name: TripRoutes.tripExpenseDetail,
        pageBuilder: (context, state) {
          final tripId = int.tryParse(state.pathParameters['tripId'] ?? '');
          final expenseId = int.tryParse(
            state.pathParameters['expenseId'] ?? '',
          );
          if (tripId == null || expenseId == null) {
            return buildPageWithTransition(
              context: context,
              state: state,
              child: const UnknownRoutePage(error: 'Invalid expense route'),
            );
          }
          return buildPageWithTransition(
            context: context,
            state: state,
            child: ExpenseDetailPage(tripId: tripId, expenseId: expenseId),
          );
        },
      ),
      GoRoute(
        path: AppRoutePaths.tripBalances,
        name: TripRoutes.tripBalances,
        pageBuilder: (context, state) {
          final tripId = int.tryParse(state.pathParameters['tripId'] ?? '');
          if (tripId == null) {
            return buildPageWithTransition(
              context: context,
              state: state,
              child: const UnknownRoutePage(error: 'Invalid trip id'),
            );
          }
          return buildPageWithTransition(
            context: context,
            state: state,
            child: BalancesSettlementPage(tripId: tripId),
          );
        },
      ),
    ],
    errorBuilder: (context, state) => UnknownRoutePage(error: state.error),
  );
}

String? authRedirect(
  String matchedLocation,
  SplashState splashState,
  AsyncValue<bool> authAsync,
) {
  if (!splashState.isReady) {
    return matchedLocation == AppRoutePaths.splash
        ? null
        : AppRoutePaths.splash;
  }

  final onSplash = matchedLocation == AppRoutePaths.splash;

  // While the auth check is re-running (logout, login, session expiry) hold
  // the current screen. Guessing from the stale splash value would bounce a
  // signed-out user back to the shell for a frame and rebuild it twice.
  if (authAsync.isLoading && !onSplash) return null;

  final isLoggedIn = authAsync.value ?? splashState.isLoggedIn;
  final goingToPublic = AppRoutePaths.publicPaths.contains(matchedLocation);

  if (onSplash) {
    if (isLoggedIn) return AppRoutePaths.home;
    return splashState.showOnboarding
        ? AppRoutePaths.onboarding
        : AppRoutePaths.login;
  }

  if (!isLoggedIn && !goingToPublic) {
    return AppRoutePaths.login;
  }
  if (isLoggedIn && goingToPublic) {
    return AppRoutePaths.home;
  }
  return null;
}

class _AuthRefreshNotifier extends ChangeNotifier {
  _AuthRefreshNotifier(this._ref) {
    _authSubscription = _ref.listen<AsyncValue<bool>>(
      isAuthenticatedProvider,
      (_, _) => notifyListeners(),
    );
    _splashSubscription = _ref.listen<SplashState>(
      splashControllerProvider,
      (_, _) => notifyListeners(),
    );
  }

  final Ref _ref;
  late final ProviderSubscription<AsyncValue<bool>> _authSubscription;
  late final ProviderSubscription<SplashState> _splashSubscription;

  @override
  void dispose() {
    _authSubscription.close();
    _splashSubscription.close();
    super.dispose();
  }
}

class UnknownRoutePage extends StatelessWidget {
  const UnknownRoutePage({super.key, this.error});

  final Object? error;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;

    return Scaffold(
      appBar: AppBar(title: Text(context.language.errorNotFound)),
      body: Center(
        child: Padding(
          padding: AppSize.pagePadding,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.all(AppSize.space2xl),
                decoration: BoxDecoration(
                  color: colors.surfaceContainerHigh,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.help_outline,
                  size: AppSize.iconLg,
                  color: colors.icon,
                ),
              ),
              SizedBox(height: AppSize.space2xl),
              Text(
                context.language.errorNotFound,
                style: textStyles.titleLarge.copyWith(
                  color: colors.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: AppSize.spaceSm),
              Text(
                'The page you are looking for could not be found.',
                style: textStyles.bodyMedium.copyWith(
                  color: colors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: AppSize.space2xl),
              AppButton(
                label: context.language.homeTab,
                expand: false,
                onPressed: () => context.go(AppRoutePaths.home),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
