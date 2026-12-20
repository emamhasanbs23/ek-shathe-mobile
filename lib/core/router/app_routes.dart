/// Central route path strings for GoRouter.
abstract final class AppRoutePaths {
  static const splash = '/splash';
  static const home = '/';
  static const discover = '/discover';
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
  static const login = 'login';
  static const register = 'register';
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

/// GoRouter name constants for the home shell (legacy).
class HomeRoutes {
  HomeRoutes._();

  static const home = 'home';
}
