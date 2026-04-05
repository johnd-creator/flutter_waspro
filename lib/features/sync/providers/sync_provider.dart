import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/sync_queue_service.dart';
import '../services/background_sync_manager.dart';
import '../services/sync_orchestrator.dart';

/// Sync Controller - Main API for sync operations
class SyncController {
  final SyncOrchestrator orchestrator;
  final BackgroundSyncManager backgroundSyncManager;
  final SyncQueueService syncQueueService;

  SyncController({
    required this.orchestrator,
    required this.backgroundSyncManager,
    required this.syncQueueService,
  });

  // ===========================================================================
  // PUBLIC API
  // ===========================================================================

  /// Execute full sync cycle
  Future<SyncOrchestrationResult> sync({
    bool force = false,
    SyncProgressCallback? onProgress,
  }) async {
    return orchestrator.executeFullSync(
      forceSync: force,
      onProgress: onProgress,
    );
  }

  /// Quick sync for specific item
  Future<bool> quickSync({
    required String entityType,
    required String entityId,
    required String action,
  }) async {
    return orchestrator.quickSync(
      entityType: entityType,
      entityId: entityId,
      action: action,
    );
  }

  /// Get sync status
  Future<SyncStatus> get status => orchestrator.getSyncStatus();

  /// Check if sync is needed
  Future<bool> get needsSync => orchestrator.needsSync();

  /// Initialize background sync
  Future<void> initialize() => backgroundSyncManager.initialize();

  /// Pause background sync
  Future<void> pause() => backgroundSyncManager.pauseSync();

  /// Resume background sync
  Future<void> resume() => backgroundSyncManager.resumeSync();

  /// Clear old sync queue items
  Future<int> clearOldItems({Duration? olderThan}) async {
    return syncQueueService.clearOldProcessedItems(
      olderThan: olderThan ?? const Duration(days: 7),
    );
  }
}

/// Sync Controller Provider
final syncControllerProvider = Provider<SyncController>((ref) {
  final orchestrator = ref.watch(syncOrchestratorProvider);
  final backgroundSyncManager = ref.watch(backgroundSyncManagerProvider);
  final syncQueueService = ref.watch(syncQueueServiceProvider);

  return SyncController(
    orchestrator: orchestrator,
    backgroundSyncManager: backgroundSyncManager,
    syncQueueService: syncQueueService,
  );
});

// ===========================================================================
  // CONVENIENCE PROVIDERS
  // ===========================================================================

/// Pending sync count (stream updates)
final pendingSyncCountProvider = StreamProvider<int>((ref) async* {
  final controller = ref.watch(syncControllerProvider);

  // Initial value
  yield await controller.syncQueueService.getPendingCount();

  // In production, you'd want to listen to actual changes
  // For now, just yield once
});

/// Sync status (stream updates)
final liveSyncStatusProvider = StreamProvider<SyncStatus>((ref) async* {
  final controller = ref.watch(syncControllerProvider);

  // Initial value
  yield await controller.status;

  // In production, poll for changes
  // For now, just yield once
});

/// Last sync time provider
final lastSyncTimeProvider = Provider<DateTime?>((ref) {
  final status = ref.watch(liveSyncStatusProvider);
  return status.value?.lastSyncTime;
});

/// Is syncing provider
final isSyncingProvider = Provider<bool>((ref) {
  final status = ref.watch(liveSyncStatusProvider);
  return status.value?.isSyncing ?? false;
});

/// Has pending sync provider
final hasPendingSyncProvider = Provider<bool>((ref) {
  final count = ref.watch(pendingSyncCountProvider);
  return (count.value ?? 0) > 0;
});

// ===========================================================================
  // SYNC ACTIONS
  // ===========================================================================

/// Sync action provider - triggers sync when called
final syncActionProvider = FutureProvider.family<void, bool>((ref, force) async {
  final controller = ref.watch(syncControllerProvider);
  await controller.sync(force: force);
});

/// Quick sync action provider
final quickSyncActionProvider = FutureProvider.family<bool, ({
  String entityType,
  String entityId,
  String action,
})>((ref, params) async {
  final controller = ref.watch(syncControllerProvider);
  return controller.quickSync(
    entityType: params.entityType,
    entityId: params.entityId,
    action: params.action,
  );
});

// ===========================================================================
  // SYNC STATE NOTIFIER (for reactive UI)
  // ===========================================================================

class SyncStateNotifier extends StateNotifier<SyncUIState> {
  final SyncController controller;

  SyncStateNotifier(this.controller) : super(const SyncUIState()) {
    _initialize();
  }

  /// Initialize and load initial status
  Future<void> _initialize() async {
    state = const SyncUIState(isLoading: true);
    await _updateStatus();
  }

  /// Update sync status
  Future<void> _updateStatus() async {
    final status = await controller.status;
    final pendingCount = await controller.syncQueueService.getPendingCount();

    state = SyncUIState(
      isLoading: false,
      isConnected: status.isConnected,
      pendingCount: pendingCount,
      lastSyncTime: status.lastSyncTime,
      isSyncing: status.isSyncing,
      needsSync: pendingCount > 0,
    );
  }

  /// Execute sync
  Future<void> executeSync({bool force = false}) async {
    state = state.copyWith(isSyncing: true, syncError: null);

    try {
      final result = await controller.sync(force: force);

      if (result.isSuccess) {
        state = state.copyWith(
          isSyncing: false,
          lastSyncTime: DateTime.now(),
          syncMessage: 'Synced ${result.syncedCount} items successfully',
        );
      } else {
        state = state.copyWith(
          isSyncing: false,
          syncError: result.error ?? 'Sync failed',
        );
      }

      // Update status after sync
      await _updateStatus();
    } catch (e) {
      state = state.copyWith(
        isSyncing: false,
        syncError: e.toString(),
      );
    }
  }

  /// Clear error message
  void clearError() {
    state = state.copyWith(syncError: null);
  }

  /// Refresh status
  Future<void> refresh() async {
    await _updateStatus();
  }
}

/// Sync UI State
class SyncUIState {
  final bool isLoading;
  final bool isConnected;
  final int pendingCount;
  final DateTime? lastSyncTime;
  final bool isSyncing;
  final bool needsSync;
  final String? syncMessage;
  final String? syncError;

  const SyncUIState({
    this.isLoading = false,
    this.isConnected = true,
    this.pendingCount = 0,
    this.lastSyncTime,
    this.isSyncing = false,
    this.needsSync = false,
    this.syncMessage,
    this.syncError,
  });

  SyncUIState copyWith({
    bool? isLoading,
    bool? isConnected,
    int? pendingCount,
    DateTime? lastSyncTime,
    bool? isSyncing,
    bool? needsSync,
    String? syncMessage,
    String? syncError,
  }) {
    return SyncUIState(
      isLoading: isLoading ?? this.isLoading,
      isConnected: isConnected ?? this.isConnected,
      pendingCount: pendingCount ?? this.pendingCount,
      lastSyncTime: lastSyncTime ?? this.lastSyncTime,
      isSyncing: isSyncing ?? this.isSyncing,
      needsSync: needsSync ?? this.needsSync,
      syncMessage: syncMessage,
      syncError: syncError,
    );
  }
}

/// Sync State Notifier Provider
final syncStateNotifierProvider =
    StateNotifierProvider<SyncStateNotifier, SyncUIState>((ref) {
  final controller = ref.watch(syncControllerProvider);
  return SyncStateNotifier(controller);
});
