abstract final class AuthEndpoints {
  static const register = '/api/v1/auth/register';
  static const login = '/api/v1/auth/login';
  static const refresh = '/api/v1/auth/refresh';
  static const logout = '/api/v1/auth/logout';
}

abstract final class TripEndpoints {
  static const trips = '/api/v1/trips';
  static const mine = '/api/v1/trips/mine';
  static const discover = '/api/v1/trips/discover';
  static String trip(int tripId) => '/api/v1/trips/$tripId';
  static String joinRequests(int tripId) =>
      '/api/v1/trips/$tripId/join-requests';
  static String acceptJoinRequest(int tripId, int requestId) =>
      '/api/v1/trips/$tripId/join-requests/$requestId/accept';
  static String rejectJoinRequest(int tripId, int requestId) =>
      '/api/v1/trips/$tripId/join-requests/$requestId/reject';
  static String members(int tripId) => '/api/v1/trips/$tripId/members';
  static String status(int tripId) => '/api/v1/trips/$tripId/status';
}
