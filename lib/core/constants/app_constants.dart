/// Application Constants untuk waspro mobile app
class AppConstants {
  // App Info
  static const String appName = 'Waspro Mobile';
  static const String appVersion = '1.0.0';

  // Storage Keys
  static const String keyAccessToken = 'access_token';
  static const String keyRefreshToken = 'refresh_token';
  static const String keyUserId = 'user_id';
  static const String keyLastSync = 'last_sync';
  static const String keyOnboardingCompleted = 'onboarding_completed';

  // Sync Settings
  static const Duration syncInterval = Duration(minutes: 15);
  static const Duration maxRetryDelay = Duration(hours: 1);
  static const int maxSyncRetries = 5;

  // Cache Settings
  static const Duration dashboardCacheDuration = Duration(minutes: 5);
  static const Duration listCacheDuration = Duration(minutes: 10);
  static const Duration userCacheDuration = Duration(hours: 1);

  // Pagination
  static const int defaultPageSize = 20;
  static const List<int> pageSizeOptions = [10, 20, 50, 100];

  // Date Formats
  static const String dateFormatDisplay = 'dd MMM yyyy';
  static const String dateFormatApi = 'yyyy-MM-dd';
  static const String dateTimeFormatDisplay = 'dd MMM yyyy, HH:mm';
  static const String dateTimeFormatApi = "yyyy-MM-dd'T'HH:mm:ss";

  // Status
  static const String statusDraft = 'draft';
  static const String statusSubmitted = 'submitted';
  static const String statusApproved = 'approved';
  static const String statusRejected = 'rejected';
  static const String statusCancelled = 'cancelled';

  // Transportation Status
  static const String statusPending = 'pending';
  static const String statusDispatched = 'dispatched';
  static const String statusDelivered = 'delivered';

  // FABA Material Types
  static const String fabaFlyAsh = 'fly_ash';
  static const String fabaBottomAsh = 'bottom_ash';

  // FABA Movement Types
  static const String movementIn = 'in';
  static const String movementOut = 'out';
  static const String movementAdjustment = 'adjustment';

  // Permission Slugs
  static const String permWasteRecordsView = 'waste_records.view';
  static const String permWasteRecordsViewOwn = 'waste_records.view_own';
  static const String permWasteRecordsCreate = 'waste_records.create';
  static const String permWasteRecordsUpdate = 'waste_records.update';
  static const String permWasteRecordsDelete = 'waste_records.delete';
  static const String permWasteRecordsSubmit = 'waste_records.submit';
  static const String permWasteRecordsApprove = 'waste_records.approve';
  static const String permWasteRecordsReject = 'waste_records.reject';

  static const String permTransportationView = 'transportation.view';
  static const String permTransportationCreate = 'transportation.create';
  static const String permTransportationUpdate = 'transportation.update';
  static const String permTransportationDelete = 'transportation.delete';
  static const String permTransportationDispatch = 'transportation.dispatch';
  static const String permTransportationDeliver = 'transportation.deliver';
  static const String permTransportationCancel = 'transportation.cancel';

  // UI Constants
  static const double borderRadiusSmall = 4.0;
  static const double borderRadiusMedium = 8.0;
  static const double borderRadiusLarge = 16.0;

  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;

  static const double fontSizeSmall = 12.0;
  static const double fontSizeMedium = 14.0;
  static const double fontSizeLarge = 16.0;
  static const double fontSizeXLarge = 20.0;
  static const double fontSizeXXLarge = 24.0;

  // Animation Durations
  static const Duration animationDurationShort = Duration(milliseconds: 200);
  static const Duration animationDurationMedium = Duration(milliseconds: 300);
  static const Duration animationDurationLong = Duration(milliseconds: 500);
}
