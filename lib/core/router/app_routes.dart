/// Central route path strings for GoRouter.
abstract final class AppRoutePaths {
  static const splash = '/splash';
  static const home = '/';
  static const discover = '/discover';
  static const myTrips = '/my-trips';
  static const createTrip = '/trips/create';
  static const tripDetail = '/trips/:tripId';
  static const login = '/login';
  static const register = '/register';

  static String tripDetailPath(int tripId) => '/trips/$tripId';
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
  static const createTrip = 'createTrip';
  static const tripDetail = 'tripDetail';
}

/// GoRouter name constants for the home shell (legacy).
class HomeRoutes {
  HomeRoutes._();

  static const home = 'home';
}
