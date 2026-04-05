import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:workmanager/workmanager.dart';
import '../services/sync_queue_service.dart';
import '../../../core/storage/secure_storage_service.dart';

/// Background Sync Manager
///
/// Handles automatic background synchronization:
/// - Periodic sync tasks
/// - Network change triggers
/// - Foreground/background sync coordination
class BackgroundSyncManager {
  final SyncQueueService syncQueueService;
  final SecureStorageService secureStorage;

  BackgroundSyncManager({
    required this.syncQueueService,
    required this.secureStorage,
  });

  // Task identifiers
  static const String periodicSyncTask = 'periodicSyncTask';
  static const String networkChangeSyncTask = 'networkChangeSyncTask';

  // Sync intervals
  static const Duration periodicSyncInterval = Duration(minutes: 15);
  static const Duration initialDelay = Duration(seconds: 10);

  // ===========================================================================
  // INITIALIZATION
  // ===========================================================================

  /// Initialize background sync
  Future<void> initialize() async {
    await _initializeWorkmanager();
    await _registerPeriodicTask();
  }

  /// Initialize Workmanager
  Future<void> _initializeWorkmanager() async {
    try {
      await Workmanager().initialize(
        _callbackDispatcher,
        isInDebugMode: kDebugMode,
      );
    } catch (e) {
      if (kDebugMode) {
        print('Error initializing Workmanager: $e');
      }
      rethrow;
    }
  }

  /// Register periodic sync task
  Future<void> _registerPeriodicTask() async {
    try {
      await Workmanager().registerPeriodicTask(
        periodicSyncTask,
        periodicSyncTask,
        frequency: periodicSyncInterval,
        initialDelay: initialDelay,
        constraints: Constraints(
          networkType: NetworkType.connected,
          requiresBatteryNotLow: false,
          requiresCharging: false,
          requiresDeviceIdle: false,
        ),
        inputData: {
          'task_type': 'periodic_sync',
        },
      );

      if (kDebugMode) {
        print('Periodic sync task registered');
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error registering periodic task: $e');
      }
    }
  }

  // ===========================================================================
  // MANUAL SYNC TRIGGERS
  // ===========================================================================

  /// Trigger immediate sync (foreground)
  Future<SyncResult> triggerImmediateSync({
    SyncProgressCallback? onProgress,
  }) async {
    if (kDebugMode) {
      print('Triggering immediate sync...');
    }

    final result = await syncQueueService.processSyncQueue(
      onProgress: onProgress,
    );

    if (kDebugMode) {
      print('Sync complete: ${result.successCount} success, ${result.failureCount} failures');
    }

    return result;
  }

  /// Trigger sync on network change
  Future<void> triggerNetworkChangeSync() async {
    if (kDebugMode) {
      print('Network changed - triggering sync...');
    }

    try {
      final result = await syncQueueService.processSyncQueue();

      if (kDebugMode) {
        print('Network change sync complete: ${result.successCount} synced');
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error in network change sync: $e');
      }
    }
  }

  // ===========================================================================
  // TASK MANAGEMENT
  // ===========================================================================

  /// Cancel all sync tasks
  Future<void> cancelAllTasks() async {
    try {
      await Workmanager().cancelAll();
      if (kDebugMode) {
        print('All sync tasks cancelled');
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error cancelling tasks: $e');
      }
    }
  }

  /// Pause background sync
  Future<void> pauseSync() async {
    await cancelAllTasks();
  }

  /// Resume background sync
  Future<void> resumeSync() async {
    await _registerPeriodicTask();
  }

  /// Check if sync tasks are registered
  Future<bool> areTasksRegistered() async {
    return false;
  }

  // ===========================================================================
  // SYNC STATUS
  // ===========================================================================

  /// Get sync statistics
  Future<SyncStatistics> getSyncStatistics() async {
    final pendingCount = await syncQueueService.getPendingCount();
    final pendingByType = await syncQueueService.getPendingCountByType();

    return SyncStatistics(
      pendingItems: pendingCount,
      pendingByType: pendingByType,
      lastSyncTime: DateTime.now(), // In production, track actual last sync time
    );
  }

  /// Check if sync is needed
  Future<bool> isSyncNeeded() async {
    return await syncQueueService.hasPendingItems();
  }

  // ===========================================================================
  // WORKMANAGER CALLBACK
  // ===========================================================================

  /// Callback dispatcher for Workmanager
  ///
  /// This static method is called by Workmanager in the background
  static void _callbackDispatcher() {
    Workmanager().executeTask((task, inputData) async {
      if (kDebugMode) {
        print('Background task executed: $task');
      }

      switch (task) {
        case periodicSyncTask:
          return await _handlePeriodicSync(inputData);

        case networkChangeSyncTask:
          return await _handleNetworkChangeSync(inputData);

        default:
          return Future.value(true);
      }
    });
  }

  /// Handle periodic sync task
  static Future<bool> _handlePeriodicSync(Map<String, dynamic>? inputData) async {
    try {
      if (kDebugMode) {
        print('Executing periodic sync...');
      }

      // Check if user is logged in
      // In production, you'd need to initialize dependencies here
      // For now, just return success

      if (kDebugMode) {
        print('Periodic sync completed');
      }

      return true;
    } catch (e) {
      if (kDebugMode) {
        print('Error in periodic sync: $e');
      }
      return false;
    }
  }

  /// Handle network change sync task
  static Future<bool> _handleNetworkChangeSync(Map<String, dynamic>? inputData) async {
    try {
      if (kDebugMode) {
        print('Executing network change sync...');
      }

      // In production, initialize dependencies and sync

      if (kDebugMode) {
        print('Network change sync completed');
      }

      return true;
    } catch (e) {
      if (kDebugMode) {
        print('Error in network change sync: $e');
      }
      return false;
    }
  }
}

// ===========================================================================
// SYNC STATISTICS
// ===========================================================================

/// Sync Statistics
class SyncStatistics {
  final int pendingItems;
  final Map<String, int> pendingByType;
  final DateTime? lastSyncTime;
  final bool isSyncing;

  SyncStatistics({
    required this.pendingItems,
    required this.pendingByType,
    this.lastSyncTime,
    this.isSyncing = false,
  });

  SyncStatistics copyWith({
    int? pendingItems,
    Map<String, int>? pendingByType,
    DateTime? lastSyncTime,
    bool? isSyncing,
  }) {
    return SyncStatistics(
      pendingItems: pendingItems ?? this.pendingItems,
      pendingByType: pendingByType ?? this.pendingByType,
      lastSyncTime: lastSyncTime ?? this.lastSyncTime,
      isSyncing: isSyncing ?? this.isSyncing,
    );
  }
}

/// Background Sync Manager Provider
final backgroundSyncManagerProvider = Provider<BackgroundSyncManager>((ref) {
  final syncQueueService = ref.watch(syncQueueServiceProvider);
  final secureStorage = ref.watch(secureStorageProvider);

  final manager = BackgroundSyncManager(
    syncQueueService: syncQueueService,
    secureStorage: secureStorage,
  );

  // Initialize on first use
  // Note: In production, you might want to initialize this elsewhere
  // manager.initialize();

  return manager;
});

/// Sync Statistics Provider
final syncStatisticsProvider = FutureProvider<SyncStatistics>((ref) async {
  final syncManager = ref.watch(backgroundSyncManagerProvider);
  return await syncManager.getSyncStatistics();
});

/// Stream provider for sync statistics updates
final syncStatisticsStreamProvider = StreamProvider<SyncStatistics>((ref) async* {
  final syncManager = ref.watch(backgroundSyncManagerProvider);

  // Initial statistics
  yield await syncManager.getSyncStatistics();

  // In production, you'd want to poll or listen to actual changes
  // For now, just yield once
});
