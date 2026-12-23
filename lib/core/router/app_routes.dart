/// Central route path strings for GoRouter.
abstract final class AppRoutePaths {
  static const splash = '/splash';
  static const onboarding = '/onboarding';

  /// Home tab: greeting, weather and open trips.
  static const home = '/';
  static const discover = '/discover';

  /// Full-screen list of all the user's trips ("See all" on Home).
  static const myTrips = '/my-trips';
  static const notifications = '/notifications';
  static const myProfile = '/profile';
  static const userProfile = '/profiles/:userId';
  static const createTrip = '/trips/create';
  static const bookmarks = '/bookmarks';
  static const tripDetail = '/trips/:tripId';
  static const tripExpenses = '/trips/:tripId/expenses';
  static const tripExpenseCreate = '/trips/:tripId/expenses/create';
  static const tripExpenseDetail = '/trips/:tripId/expenses/:expenseId';
  static const tripBalances = '/trips/:tripId/balances';
  static const login = '/login';
  static const register = '/register';
  static const verifyEmail = '/verify-email';
  static const forgotPassword = '/forgot-password';
  static const resetCode = '/forgot-password/verify';
  static const resetPassword = '/reset-password';

  /// Screens reachable while signed out.
  static const Set<String> publicPaths = {
    onboarding,
    login,
    register,
    verifyEmail,
    forgotPassword,
    resetCode,
    resetPassword,
  };

  /// [email] pre-fills the sign-in form (after a password reset).
  static String loginPath({String? email}) => Uri(
    path: login,
    queryParameters: email == null ? null : {'email': email},
  ).toString();

  static String forgotPasswordPath([String? email]) => Uri(
    path: forgotPassword,
    queryParameters: email == null || email.isEmpty ? null : {'email': email},
  ).toString();

  static String resetCodePath(String email) =>
      Uri(path: resetCode, queryParameters: {'email': email}).toString();

  /// [resend] asks the screen to email a fresh code when it opens (used when
  /// login finds an unverified account, whose old code may have expired).
  static String verifyEmailPath(String email, {bool resend = false}) => Uri(
    path: verifyEmail,
    queryParameters: {'email': email, if (resend) 'resend': '1'},
  ).toString();

  static String tripDetailPath(int tripId) => '/trips/$tripId';
  static String userProfilePath(int userId) => '/profiles/$userId';
  static String tripExpensesPath(int tripId) => '/trips/$tripId/expenses';
  static String tripExpenseCreatePath(int tripId) =>
      '/trips/$tripId/expenses/create';
  static String tripExpenseDetailPath(int tripId, int expenseId) =>
      '/trips/$tripId/expenses/$expenseId';
  static String tripBalancesPath(int tripId) => '/trips/$tripId/balances';
}

/// GoRouter name constants for auth-related routes.
class AuthRoutes {
  AuthRoutes._();

  static const splash = 'splash';
  static const onboarding = 'onboarding';
  static const login = 'login';
  static const register = 'register';
  static const verifyEmail = 'verifyEmail';
  static const forgotPassword = 'forgotPassword';
  static const resetCode = 'resetCode';
  static const resetPassword = 'resetPassword';
}

/// Passed to the reset-password route via `extra` so the token never sits
/// in the URL.
class ResetPasswordArgs {
  const ResetPasswordArgs({required this.email, required this.resetToken});

  final String email;
  final String resetToken;
}

/// GoRouter name constants for the trips shell.
class TripRoutes {
  TripRoutes._();

  static const discover = 'discover';
  static const myTrips = 'myTrips';
  static const notifications = 'notifications';
  static const myProfile = 'myProfile';
  static const userProfile = 'userProfile';
  static const createTrip = 'createTrip';
  static const bookmarks = 'bookmarks';
  static const tripDetail = 'tripDetail';
  static const tripExpenses = 'tripExpenses';
  static const tripExpenseCreate = 'tripExpenseCreate';
  static const tripExpenseDetail = 'tripExpenseDetail';
  static const tripBalances = 'tripBalances';
}

/// GoRouter name constants for the Home tab.
class HomeRoutes {
  HomeRoutes._();

  static const home = 'home';
}
