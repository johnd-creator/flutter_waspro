import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/storage/local_database.dart';
import 'sync_queue_service.dart';
import 'conflict_resolution.dart';
import 'background_sync_manager.dart';
import '../../../core/network/network_info.dart';

/// Sync Orchestrator
///
/// Coordinates all sync operations:
/// - Prioritizes sync queue operations
/// - Handles conflicts
/// - Manages sync lifecycle
class SyncOrchestrator {
  final SyncQueueService syncQueueService;
  final ConflictResolutionService conflictResolution;
  final BackgroundSyncManager backgroundSyncManager;
  final NetworkInfo networkInfo;

  SyncOrchestrator({
    required this.syncQueueService,
    required this.conflictResolution,
    required this.backgroundSyncManager,
    required this.networkInfo,
  });

  // ===========================================================================
  // SYNC ORCHESTRATION
  // ===========================================================================

  /// Execute full sync cycle
  ///
  /// This is the main method that coordinates the entire sync process
  Future<SyncOrchestrationResult> executeFullSync({
    bool forceSync = false,
    SyncProgressCallback? onProgress,
  }) async {
    if (kDebugMode) {
      print('=== Starting Full Sync Cycle ===');
    }

    // Check network connectivity
    final isConnected = await networkInfo.isConnected;
    if (!isConnected) {
      return SyncOrchestrationResult(
        isSuccess: false,
        syncedCount: 0,
        failedCount: 0,
        conflictCount: 0,
        pendingCount: await syncQueueService.getPendingCount(),
        error: 'No internet connection',
      );
    }

    // Get pending items with priority
    final pendingItems = await _getPrioritizedPendingItems();

    if (pendingItems.isEmpty && !forceSync) {
      if (kDebugMode) {
        print('No pending items to sync');
      }
      return SyncOrchestrationResult(
        isSuccess: true,
        syncedCount: 0,
        failedCount: 0,
        conflictCount: 0,
        pendingCount: 0,
      );
    }

    int syncedCount = 0;
    int failedCount = 0;
    int conflictCount = 0;
    final conflicts = <ConflictResolution>[];

    // Process each item
    for (int i = 0; i < pendingItems.length; i++) {
      final item = pendingItems[i];

      // Notify progress
      onProgress?.call(
        current: i + 1,
        total: pendingItems.length,
        item: item,
        message: 'Syncing ${item.entityType} (${item.action})',
      );

      // Process item
      final result = await _processSyncItem(item);

      if (result.isSuccess) {
        syncedCount++;
      } else if (result.hasConflict) {
        conflictCount++;
        if (result.conflict != null) {
          conflicts.add(result.conflict!);
        }
      } else {
        failedCount++;
      }
    }

    // Handle conflicts
    if (conflicts.isNotEmpty) {
      onProgress?.call(
        current: 0,
        total: conflicts.length,
        item: null,
        message: 'Resolving $conflictCount conflicts...',
      );

      final resolvedConflicts = await _resolveConflicts(conflicts);
      syncedCount += resolvedConflicts;
    }

    // Get final pending count
    final pendingCount = await syncQueueService.getPendingCount();

    if (kDebugMode) {
      print('=== Sync Complete ===');
      print('Synced: $syncedCount');
      print('Failed: $failedCount');
      print('Conflicts: $conflictCount');
      print('Pending: $pendingCount');
    }

    return SyncOrchestrationResult(
      isSuccess: failedCount == 0,
      syncedCount: syncedCount,
      failedCount: failedCount,
      conflictCount: conflictCount,
      pendingCount: pendingCount,
      conflicts: conflicts,
    );
  }

  /// Process a single sync item with conflict detection
  Future<SyncItemOrchestrationResult> _processSyncItem(SyncQueueItem item) async {
    try {
      // Check for conflicts before syncing
      final conflict = await _checkForConflict(item);

      if (conflict != null) {
        // Try to auto-resolve
        final strategy = conflictResolution.getRecommendedStrategy(conflict);
        final resolvedData = conflictResolution.resolveConflict(
          conflict.copyWith(strategy: strategy),
        );

        if (resolvedData != null) {
          // Conflict was auto-resolved
          await _syncResolvedItem(item, resolvedData);
          return SyncItemOrchestrationResult(isSuccess: true);
        } else {
          // Conflict requires manual resolution
          return SyncItemOrchestrationResult(
            isSuccess: false,
            hasConflict: true,
            conflict: conflict,
          );
        }
      }

      // No conflict, process normally
      final result = await syncQueueService.processSyncQueue(
        batchSize: 1,
      );

      if (result.isSuccessful) {
        return SyncItemOrchestrationResult(isSuccess: true);
      } else {
        return SyncItemOrchestrationResult(
          isSuccess: false,
          error: result.error,
        );
      }
    } catch (e) {
      return SyncItemOrchestrationResult(
        isSuccess: false,
        error: e.toString(),
      );
    }
  }

  // ===========================================================================
  // PRIORITIZATION
  // ===========================================================================

  /// Get pending items sorted by priority
  Future<List<SyncQueueItem>> _getPrioritizedPendingItems() async {
    final items = await syncQueueService.getPendingItems();

    // Sort by priority
    items.sort((a, b) {
      // Priority by action
      final actionPriority = {
        'delete': 1,
        'submit': 2,
        'update': 3,
        'create': 4,
      };

      final priorityA = actionPriority[a.action] ?? 5;
      final priorityB = actionPriority[b.action] ?? 5;

      if (priorityA != priorityB) {
        return priorityA.compareTo(priorityB);
      }

      // Then by creation time (oldest first)
      return a.createdAt.compareTo(b.createdAt);
    });

    return items;
  }

  // ===========================================================================
  // CONFLICT HANDLING
  // ===========================================================================

  /// Check for conflicts before syncing
  Future<ConflictResolution?> _checkForConflict(SyncQueueItem item) async {
    // TODO: Implement actual conflict checking
    // This would involve comparing local data with server data
    // For now, return null (no conflicts)
    return null;
  }

  /// Resolve multiple conflicts
  Future<int> _resolveConflicts(List<ConflictResolution> conflicts) async {
    int resolvedCount = 0;

    for (final conflict in conflicts) {
      try {
        final strategy = conflictResolution.getRecommendedStrategy(conflict);
        final resolvedData = conflictResolution.resolveConflict(
          conflict.copyWith(strategy: strategy),
        );

        if (resolvedData != null) {
          // Apply resolved data
          await _applyResolvedData(conflict, resolvedData);
          resolvedCount++;
        }
      } catch (e) {
        if (kDebugMode) {
          print('Error resolving conflict: $e');
        }
      }
    }

    return resolvedCount;
  }

  /// Apply resolved data to local database
  Future<void> _applyResolvedData(
    ConflictResolution conflict,
    Map<String, dynamic> resolvedData,
  ) async {
    // TODO: Implement based on entity type
    // This would update the local database with the resolved data
    if (kDebugMode) {
      print('Applied resolved data for ${conflict.entityType}/${conflict.entityId}');
    }
  }

  /// Sync item with resolved data
  Future<void> _syncResolvedItem(
    SyncQueueItem item,
    Map<String, dynamic> resolvedData,
  ) async {
    // TODO: Implement actual sync with resolved data
    if (kDebugMode) {
      print('Synced resolved item: ${item.entityType}/${item.entityId}');
    }
  }

  // ===========================================================================
  // QUICK SYNC (for specific operations)
  // ===========================================================================

  /// Quick sync for high-priority operations (e.g., approvals)
  Future<bool> quickSync({
    required String entityType,
    required String entityId,
    required String action,
  }) async {
    if (kDebugMode) {
      print('Quick sync: $entityType/$entityId ($action)');
    }

    // Check connectivity
    final isConnected = await networkInfo.isConnected;
    if (!isConnected) {
      return false;
    }

    // TODO: Implement quick sync logic
    // This would sync a single item immediately

    return true;
  }

  // ===========================================================================
  // SYNC STATUS
  // ===========================================================================

  /// Get comprehensive sync status
  Future<SyncStatus> getSyncStatus() async {
    final isConnected = await networkInfo.isConnected;
    final pendingCount = await syncQueueService.getPendingCount();
    final pendingByType = await syncQueueService.getPendingCountByType();
    final lastSyncTime = await _getLastSyncTime();

    return SyncStatus(
      isConnected: isConnected,
      pendingItems: pendingCount,
      pendingByType: pendingByType,
      lastSyncTime: lastSyncTime,
      isSyncing: false, // In production, track actual sync state
    );
  }

  /// Check if sync is needed
  Future<bool> needsSync() async {
    final pendingCount = await syncQueueService.getPendingCount();
    return pendingCount > 0;
  }

  /// Get last sync time
  Future<DateTime?> _getLastSyncTime() async {
    // TODO: Implement actual last sync time tracking
    // For now, return null
    return null;
  }
}

// ===========================================================================
// RESULT CLASSES
// ===========================================================================

/// Sync Orchestration Result
class SyncOrchestrationResult {
  final bool isSuccess;
  final int syncedCount;
  final int failedCount;
  final int conflictCount;
  final int pendingCount;
  final String? error;
  final List<ConflictResolution>? conflicts;

  SyncOrchestrationResult({
    required this.isSuccess,
    required this.syncedCount,
    required this.failedCount,
    required this.conflictCount,
    required this.pendingCount,
    this.error,
    this.conflicts,
  });

  bool get hasErrors => failedCount > 0 || error != null;
  bool get hasConflicts => conflictCount > 0;
  int get totalProcessed => syncedCount + failedCount + conflictCount;
}

/// Sync Item Orchestration Result
class SyncItemOrchestrationResult {
  final bool isSuccess;
  final bool hasConflict;
  final ConflictResolution? conflict;
  final String? error;

  SyncItemOrchestrationResult({
    required this.isSuccess,
    this.hasConflict = false,
    this.conflict,
    this.error,
  });
}

/// Sync Status
class SyncStatus {
  final bool isConnected;
  final int pendingItems;
  final Map<String, int> pendingByType;
  final DateTime? lastSyncTime;
  final bool isSyncing;

  SyncStatus({
    required this.isConnected,
    required this.pendingItems,
    required this.pendingByType,
    this.lastSyncTime,
    required this.isSyncing,
  });

  bool get needsSync => pendingItems > 0;
}

/// Sync Phase
enum SyncPhase {
  checking,
  processing,
  resolvingConflicts,
  completing,
}

// ===========================================================================
// PROVIDERS
// ===========================================================================

/// Sync Orchestrator Provider
final syncOrchestratorProvider = Provider<SyncOrchestrator>((ref) {
  final syncQueueService = ref.watch(syncQueueServiceProvider);
  final db = ref.watch(databaseProvider);
  final conflictResolution = ConflictResolutionService(db: db);
  final backgroundSyncManager = ref.watch(backgroundSyncManagerProvider);
  final networkInfo = ref.watch(networkInfoProvider);

  return SyncOrchestrator(
    syncQueueService: syncQueueService,
    conflictResolution: conflictResolution,
    backgroundSyncManager: backgroundSyncManager,
    networkInfo: networkInfo,
  );
});

/// Sync Status Provider
final syncStatusProvider = FutureProvider<SyncStatus>((ref) async {
  final orchestrator = ref.watch(syncOrchestratorProvider);
  return await orchestrator.getSyncStatus();
});

/// Is Syncing Provider
final isSyncingProvider = Provider<bool>((ref) {
  final status = ref.watch(syncStatusProvider);
  return status.value?.isSyncing ?? false;
});

/// Pending Sync Count Provider
final pendingSyncCountProvider = Provider<int>((ref) {
  final status = ref.watch(syncStatusProvider);
  return status.value?.pendingItems ?? 0;
});
