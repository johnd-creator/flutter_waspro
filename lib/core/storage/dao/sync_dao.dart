import 'package:drift/drift.dart';
import '../local_database.dart';

/// Data Access Object for Sync operations
part 'sync_dao.g.dart';

@DriftAccessor(tables: [SyncQueue, SyncLogs])
class SyncDao extends DatabaseAccessor<AppDatabase> with _$SyncDaoMixin {
  SyncDao(super.db);

  // ===========================================================================
  // SYNC QUEUE METHODS
  // ===========================================================================

  // Enqueue sync operation
  Future<void> enqueueSync(SyncQueueItem item) {
    return into(syncQueue).insert(item);
  }

  // Get pending sync items
  Future<List<SyncQueueItem>> getPendingSyncItems({int limit = 50}) {
    return (select(syncQueue)
          ..where((tbl) => tbl.isProcessed.equals(false))
          ..orderBy([(tbl) => OrderingTerm.asc(tbl.createdAt)])
          ..limit(limit))
        .get();
  }

  // Get sync item by ID
  Future<SyncQueueItem?> getSyncItemById(String id) {
    return (select(syncQueue)..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
  }

  // Mark sync item as processed
  Future<bool> markSyncProcessed(String id, {String? error}) async {
    final item = await getSyncItemById(id);
    if (item == null) return false;

    final affectedRows = await (update(syncQueue)
          ..where((tbl) => tbl.id.equals(id)))
        .write(SyncQueueCompanion(
      isProcessed: const Value(true),
      processedAt: Value(DateTime.now()),
      lastError: error != null ? Value(error) : const Value.absent(),
      attempts: Value(item.attempts + 1),
    ));
    return affectedRows > 0;
  }

  // Increment sync attempts
  Future<bool> incrementSyncAttempts(String id) async {
    final item = await getSyncItemById(id);
    if (item == null) return false;

    final affectedRows = await (update(syncQueue)
          ..where((tbl) => tbl.id.equals(id)))
        .write(SyncQueueCompanion(attempts: Value(item.attempts + 1)));
    return affectedRows > 0;
  }

  // Delete sync item
  Future<bool> deleteSyncItem(String id) async {
    final affectedRows =
        await (delete(syncQueue)..where((tbl) => tbl.id.equals(id))).go();
    return affectedRows > 0;
  }

  // Delete processed sync items (cleanup)
  Future<int> clearProcessedSyncItems({DateTime? before}) {
    final query = delete(syncQueue)..where((tbl) => tbl.isProcessed.equals(true));

    if (before != null) {
      query.where((tbl) => tbl.processedAt.isSmallerThanValue(before));
    }

    return query.go();
  }

  // Count pending sync items
  Future<int> countPendingSyncItems() {
    final query = selectOnly(syncQueue)
      ..addColumns([syncQueue.id.count()])
      ..where(syncQueue.isProcessed.equals(false));
    return query.map((row) => row.read(syncQueue.id.count()) ?? 0).getSingle();
  }

  // Count pending sync items by entity type
  Future<Map<String, int>> countPendingSyncItemsByType() {
    final query = select(syncQueue)
      ..where((tbl) => tbl.isProcessed.equals(false));
    return query.get().then((items) {
      final counts = <String, int>{};
      for (final item in items) {
        counts[item.entityType] = (counts[item.entityType] ?? 0) + 1;
      }
      return counts;
    });
  }

  // ===========================================================================
  // SYNC LOGS METHODS
  // ===========================================================================

  // Create sync log
  Future<void> createSyncLog(SyncLog log) {
    return into(syncLogs).insert(log);
  }

  // Get recent sync logs
  Future<List<SyncLog>> getRecentSyncLogs({int limit = 20}) {
    return (select(syncLogs)
          ..orderBy([(tbl) => OrderingTerm.desc(tbl.startedAt)])
          ..limit(limit))
        .get();
  }

  // Get sync log by ID
  Future<SyncLog?> getSyncLogById(String id) {
    return (select(syncLogs)..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
  }

  // Update sync log completion
  Future<bool> updateSyncLogCompletion(
    String id, {
    required bool isSuccess,
    required int successCount,
    required int failureCount,
    String? errorMessage,
  }) async {
    final affectedRows = await (update(syncLogs)..where((tbl) => tbl.id.equals(id))).write(
      SyncLogsCompanion(
        isSuccessful: Value(isSuccess),
        successCount: Value(successCount),
        failureCount: Value(failureCount),
        errorMessage: errorMessage != null ? Value(errorMessage) : const Value.absent(),
        completedAt: Value(DateTime.now()),
      ),
    );
    return affectedRows > 0;
  }

  // Get last successful sync time
  Future<DateTime?> getLastSuccessfulSyncTime() {
    final query = select(syncLogs)
      ..where((tbl) => tbl.isSuccessful.equals(true))
      ..orderBy([(tbl) => OrderingTerm.desc(tbl.completedAt)])
      ..limit(1);

    return query.getSingleOrNull().then((log) => log?.completedAt);
  }

  // Clean old sync logs (keep last 100)
  Future<int> cleanOldSyncLogs() {
    // Get all log IDs except the 100 most recent
    return (select(syncLogs)
          ..orderBy([(tbl) => OrderingTerm.desc(tbl.startedAt)])
          ..limit(100, offset: 100))
        .get()
        .then((oldLogs) async {
      if (oldLogs.isEmpty) return 0;

      final ids = oldLogs.map((log) => log.id).toList();
      return (delete(syncLogs)..where((tbl) => tbl.id.isIn(ids))).go();
    });
  }

  // ===========================================================================
  // UTILITY METHODS
  // ===========================================================================

  // Get sync statistics
  Future<SyncStatistics> getSyncStatistics() async {
    final pendingCount = await countPendingSyncItems();
    final lastSyncTime = await getLastSuccessfulSyncTime();
    final recentLogs = await getRecentSyncLogs(limit: 1);

    return SyncStatistics(
      pendingItems: pendingCount,
      lastSyncTime: lastSyncTime,
      lastSyncStatus: recentLogs.isNotEmpty ? recentLogs.first.isSuccessful : null,
    );
  }

  // Clear all sync data (for testing/debugging)
  Future<void> clearAllSyncData() async {
    await delete(syncQueue).go();
    await delete(syncLogs).go();
  }
}

/// Sync statistics
class SyncStatistics {
  final int pendingItems;
  final DateTime? lastSyncTime;
  final bool? lastSyncStatus;

  SyncStatistics({
    required this.pendingItems,
    this.lastSyncTime,
    this.lastSyncStatus,
  });

  bool get isSynced => pendingItems == 0 && (lastSyncStatus ?? false);
}
