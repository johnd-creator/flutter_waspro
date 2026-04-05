import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../../core/error/exceptions.dart';
import '../../../core/network/network_info.dart';
import '../../../core/storage/dao/sync_dao.dart';
import '../../../core/storage/local_database.dart';

/// Sync Queue Service Provider
final syncQueueServiceProvider = Provider<SyncQueueService>((ref) {
  final db = ref.watch(databaseProvider);
  final networkInfo = ref.watch(networkInfoProvider);
  return SyncQueueService(
    db: db,
    networkInfo: networkInfo,
  );
});

/// Sync Queue Service
///
/// Manages the sync queue for offline-first operations:
/// - Enqueue CRUD operations
/// - Process queue when online
/// - Retry failed operations
/// - Handle sync status
class SyncQueueService {
  final AppDatabase db;
  final NetworkInfo networkInfo;
  final Uuid _uuid = const Uuid();

  SyncQueueService({
    required this.db,
    required this.networkInfo,
  });

  // Sync Queue DAO
  SyncDao get _syncDao => db.syncDao;

  // ===========================================================================
  // ENQUEUE OPERATIONS
  // ===========================================================================

  /// Enqueue a create operation
  Future<void> enqueueCreate({
    required String entityType,
    required String entityId,
    required Map<String, dynamic> payload,
  }) async {
    final syncItem = SyncQueueItem(
      id: _uuid.v4(),
      entityType: entityType,
      entityId: entityId,
      action: 'create',
      payload: _encodePayload(payload),
      attempts: 0,
      lastError: null,
      createdAt: DateTime.now(),
      processedAt: null,
      isProcessed: false,
    );

    await _syncDao.enqueueSync(syncItem);
  }

  /// Enqueue an update operation
  Future<void> enqueueUpdate({
    required String entityType,
    required String entityId,
    required Map<String, dynamic> payload,
  }) async {
    final syncItem = SyncQueueItem(
      id: _uuid.v4(),
      entityType: entityType,
      entityId: entityId,
      action: 'update',
      payload: _encodePayload(payload),
      attempts: 0,
      lastError: null,
      createdAt: DateTime.now(),
      processedAt: null,
      isProcessed: false,
    );

    await _syncDao.enqueueSync(syncItem);
  }

  /// Enqueue a delete operation
  Future<void> enqueueDelete({
    required String entityType,
    required String entityId,
  }) async {
    final syncItem = SyncQueueItem(
      id: _uuid.v4(),
      entityType: entityType,
      entityId: entityId,
      action: 'delete',
      payload: '{}',
      attempts: 0,
      lastError: null,
      createdAt: DateTime.now(),
      processedAt: null,
      isProcessed: false,
    );

    await _syncDao.enqueueSync(syncItem);
  }

  /// Enqueue a submit operation (special action for records)
  Future<void> enqueueSubmit({
    required String entityType,
    required String entityId,
  }) async {
    final syncItem = SyncQueueItem(
      id: _uuid.v4(),
      entityType: entityType,
      entityId: entityId,
      action: 'submit',
      payload: '{}',
      attempts: 0,
      lastError: null,
      createdAt: DateTime.now(),
      processedAt: null,
      isProcessed: false,
    );

    await _syncDao.enqueueSync(syncItem);
  }

  // ===========================================================================
  // PROCESS SYNC QUEUE
  // ===========================================================================

  /// Process all pending sync items
  ///
  /// Returns number of successfully synced items
  Future<SyncResult> processSyncQueue({
    int batchSize = 50,
    SyncProgressCallback? onProgress,
  }) async {
    // Check if online
    final isOnline = await networkInfo.isConnected;
    if (!isOnline) {
      return SyncResult(
        successCount: 0,
        failureCount: 0,
        pendingCount: await _syncDao.countPendingSyncItems(),
        error: 'No internet connection',
      );
    }

    // Get pending items
    final pendingItems = await _syncDao.getPendingSyncItems(limit: batchSize);
    if (pendingItems.isEmpty) {
      return SyncResult(
        successCount: 0,
        failureCount: 0,
        pendingCount: 0,
      );
    }

    int successCount = 0;
    int failureCount = 0;

    // Process each item
    for (int i = 0; i < pendingItems.length; i++) {
      final item = pendingItems[i];

      // Notify progress
      onProgress?.call(
        current: i + 1,
        total: pendingItems.length,
        item: item,
      );

      // Process item
      final result = await _processSyncItem(item);

      if (result.isSuccess) {
        successCount++;
      } else {
        failureCount++;
      }
    }

    final pendingCount = await _syncDao.countPendingSyncItems();

    return SyncResult(
      successCount: successCount,
      failureCount: failureCount,
      pendingCount: pendingCount,
    );
  }

  /// Process a single sync item
  Future<SyncItemResult> _processSyncItem(SyncQueueItem item) async {
    try {
      // Decode payload
      final payload = _decodePayload(item.payload);

      // Process based on action
      switch (item.action) {
        case 'create':
          return await _processCreate(item, payload);
        case 'update':
          return await _processUpdate(item, payload);
        case 'delete':
          return await _processDelete(item);
        case 'submit':
          return await _processSubmit(item);
        default:
          throw SyncException(message: 'Unknown action: ${item.action}');
      }
    } catch (e) {
      // Mark as failed
      await _syncDao.markSyncProcessed(
        item.id,
        error: e.toString(),
      );

      return SyncItemResult(
        isSuccess: false,
        error: e.toString(),
      );
    }
  }

  // ===========================================================================
  // PROCESS SPECIFIC ACTIONS
  // ===========================================================================

  /// Process create operation
  Future<SyncItemResult> _processCreate(
    SyncQueueItem item,
    Map<String, dynamic> payload,
  ) async {
    // TODO: Implement actual API call based on entity type
    // This will be implemented in Phase 4+ when we have specific repositories

    // For now, simulate success
    await _syncDao.markSyncProcessed(item.id);
    await _markEntityAsSynced(item.entityType, item.entityId);

    return SyncItemResult(isSuccess: true);
  }

  /// Process update operation
  Future<SyncItemResult> _processUpdate(
    SyncQueueItem item,
    Map<String, dynamic> payload,
  ) async {
    // TODO: Implement actual API call
    // This will be implemented in Phase 4+ when we have specific repositories

    // For now, simulate success
    await _syncDao.markSyncProcessed(item.id);
    await _markEntityAsSynced(item.entityType, item.entityId);

    return SyncItemResult(isSuccess: true);
  }

  /// Process delete operation
  Future<SyncItemResult> _processDelete(SyncQueueItem item) async {
    // TODO: Implement actual API call
    // This will be implemented in Phase 4+

    // For now, simulate success
    await _syncDao.markSyncProcessed(item.id);

    return SyncItemResult(isSuccess: true);
  }

  /// Process submit operation
  Future<SyncItemResult> _processSubmit(SyncQueueItem item) async {
    // TODO: Implement actual API call
    // This will be implemented in Phase 4+

    // For now, simulate success
    await _syncDao.markSyncProcessed(item.id);
    await _markEntityAsSynced(item.entityType, item.entityId);

    return SyncItemResult(isSuccess: true);
  }

  // ===========================================================================
  // RETRY LOGIC
  // ===========================================================================

  /// Retry failed sync items
  ///
  /// Only retries items that haven't exceeded max attempts
  Future<int> retryFailedItems({int maxAttempts = 5}) async {
    // Get failed items
    final failedItems = await _syncDao.getPendingSyncItems();

    int retriedCount = 0;

    for (final item in failedItems) {
      if (item.attempts < maxAttempts) {
        await _syncDao.markSyncProcessed(item.id); // Reset for retry
        retriedCount++;
      }
    }

    return retriedCount;
  }

  /// Clear old processed items
  ///
  /// Removes sync queue items that were processed successfully
  /// older than the specified duration
  Future<int> clearOldProcessedItems({Duration olderThan = const Duration(days: 7)}) async {
    final cutoffDate = DateTime.now().subtract(olderThan);
    return await _syncDao.clearProcessedSyncItems(before: cutoffDate);
  }

  // ===========================================================================
  // QUEUE INFO
  // ===========================================================================

  /// Get pending sync count
  Future<int> getPendingCount() async {
    return await _syncDao.countPendingSyncItems();
  }

  /// Get pending sync count by entity type
  Future<Map<String, int>> getPendingCountByType() async {
    return await _syncDao.countPendingSyncItemsByType();
  }

  Future<List<SyncQueueItem>> getPendingItems({int limit = 50}) async {
    return _syncDao.getPendingSyncItems(limit: limit);
  }

  /// Check if there are any pending sync items
  Future<bool> hasPendingItems() async {
    final count = await getPendingCount();
    return count > 0;
  }

  // ===========================================================================
  // UTILITY METHODS
  // ===========================================================================

  /// Mark entity as synced in local database
  Future<void> _markEntityAsSynced(String entityType, String entityId) async {
    switch (entityType) {
      case 'waste_record':
        await db.wasteRecordDao.markAsSynced(entityId);
        break;
      case 'transportation':
        await db.transportationDao.markAsSynced(entityId);
        break;
      // Add more entity types as needed
      default:
        throw SyncException(message: 'Unknown entity type: $entityType');
    }
  }

  /// Encode payload to JSON string
  String _encodePayload(Map<String, dynamic> payload) {
    try {
      return jsonEncode(payload);
    } catch (e) {
      return '{}';
    }
  }

  /// Decode payload from JSON string
  Map<String, dynamic> _decodePayload(String payload) {
    try {
      return Map<String, dynamic>.from(jsonDecode(payload) as Map);
    } catch (e) {
      return {};
    }
  }
}

// ===========================================================================
// RESULT CLASSES
// ===========================================================================

/// Sync Result
class SyncResult {
  final int successCount;
  final int failureCount;
  final int pendingCount;
  final String? error;

  SyncResult({
    required this.successCount,
    required this.failureCount,
    required this.pendingCount,
    this.error,
  });

  bool get isSuccessful => error == null && failureCount == 0;
  int get totalProcessed => successCount + failureCount;
}

/// Sync Item Result
class SyncItemResult {
  final bool isSuccess;
  final String? error;

  SyncItemResult({
    required this.isSuccess,
    this.error,
  });
}

/// Sync Progress Callback
typedef SyncProgressCallback = void Function({
  required int current,
  required int total,
  SyncQueueItem? item,
  String? message,
});
