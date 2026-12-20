/// Secure-storage keys for Cholo-Mile session and preferences.
abstract final class StorageKeys {
  static const authToken = 'auth_token';
  static const refreshToken = 'refresh_token';
  static const language = 'language';
  static const userId = 'user_id';
  static const userEmail = 'user_email';
  static const optionalUpdateShownAt = 'optional_update_shown_at';
  static const rememberMe = 'remember_me';
  static const rememberedEmail = 'remembered_email';
  static const rememberedPassword = 'remembered_password';

  /// Followed by the user id: one bookmark list per account on the device.
  static const bookmarkedTripsPrefix = 'bookmarked_trips_';
}
