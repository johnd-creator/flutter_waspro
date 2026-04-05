/// Storage Constants untuk waspro mobile app
class StorageConstants {
  // Secure Storage Keys (sensitive data)
  static const String secureAccessToken = 'secure_access_token';
  static const String secureRefreshToken = 'secure_refresh_token';
  static const String securePin = 'secure_pin'; // untuk fitur PIN di masa depan
  static const String secureBiometricEnabled = 'secure_biometric_enabled';

  // Shared Preferences Keys (non-sensitive data)
  static const String prefUserId = 'pref_user_id';
  static const String prefUserName = 'pref_user_name';
  static const String prefUserEmail = 'pref_user_email';
  static const String prefUserAvatar = 'pref_user_avatar';

  static const String prefOrganizationId = 'pref_org_id';
  static const String prefOrganizationName = 'pref_org_name';
  static const String prefOrganizationCode = 'pref_org_code';

  static const String prefRoleId = 'pref_role_id';
  static const String prefRoleName = 'pref_role_name';
  static const String prefRoleSlug = 'pref_role_slug';

  static const String prefPermissions = 'pref_permissions';
  static const String prefAllowedActions = 'pref_allowed_actions';

  static const String prefIsLoggedIn = 'pref_is_logged_in';
  static const String prefLastLoginTime = 'pref_last_login_time';

  static const String prefLanguageCode = 'pref_language_code';
  static const String prefThemeMode = 'pref_theme_mode';

  // Sync Related
  static const String prefLastSyncTime = 'pref_last_sync_time';
  static const String prefPendingSyncCount = 'pref_pending_sync_count';
  static const String prefLastSyncStatus = 'pref_last_sync_status';

  // Cache Keys
  static const String cacheDashboard = 'cache_dashboard';
  static const String cacheLookups = 'cache_lookups';
  static const String cacheWasteRecords = 'cache_waste_records';
  static const String cacheTransportations = 'cache_transportations';
  static const String cacheFabaOptions = 'cache_faba_options';

  // Database
  static const String dbName = 'waspro.db';
  static const int dbVersion = 1;

  // Sync Queue Table
  static const String tableSyncQueue = 'sync_queue';
  static const String tableSyncLogs = 'sync_logs';

  // Tables
  static const String tableUsers = 'users';
  static const String tableOrganizations = 'organizations';
  static const String tableWasteRecords = 'waste_records';
  static const String tableTransportations = 'transportations';
  static const String tableWasteTypes = 'waste_types';
  static const String tableVendors = 'vendors';
}
