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

  /// Set once the first-launch onboarding has been seen (any value).
  static const onboardingSeen = 'onboarding_seen';

  /// Followed by the user id. Legacy device-only bookmarks: read once and
  /// uploaded to the bookmarks API, then deleted.
  static const bookmarkedTripsPrefix = 'bookmarked_trips_';
}
