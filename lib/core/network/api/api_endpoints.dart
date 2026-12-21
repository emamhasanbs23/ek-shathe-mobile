abstract final class AuthEndpoints {
  static const register = '/api/v1/auth/register';
  static const login = '/api/v1/auth/login';
  static const refresh = '/api/v1/auth/refresh';
  static const logout = '/api/v1/auth/logout';
  static const verifyEmail = '/api/v1/auth/verify-email';
  static const resendVerification = '/api/v1/auth/resend-verification';
  static const forgotPassword = '/api/v1/auth/forgot-password';
  static const verifyResetCode = '/api/v1/auth/verify-reset-code';
  static const resetPassword = '/api/v1/auth/reset-password';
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
  static String complete(int tripId) => '/api/v1/trips/$tripId/complete';
}

abstract final class BookmarkEndpoints {
  static const bookmarks = '/api/v1/trips/bookmarks';
}

abstract final class ExpenseEndpoints {
  static String expenses(int tripId) => '/api/v1/trips/$tripId/expenses';
  static String expense(int tripId, int expenseId) =>
      '/api/v1/trips/$tripId/expenses/$expenseId';
  static String balances(int tripId) => '/api/v1/trips/$tripId/balances';
}

abstract final class SettlementEndpoints {
  static String settlements(int tripId) => '/api/v1/trips/$tripId/settlements';
  static String markPaid(int tripId, int settlementId) =>
      '/api/v1/trips/$tripId/settlements/$settlementId/mark-paid';
  static String confirm(int tripId, int settlementId) =>
      '/api/v1/trips/$tripId/settlements/$settlementId/confirm';
}
