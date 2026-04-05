import 'package:flutter/foundation.dart';
import '../../../core/storage/local_database.dart';

/// Conflict Resolution Strategy
enum ConflictStrategy {
  serverWins, // Server data overwrites local
  clientWins, // Local data overwrites server
  timestampWins, // Most recent timestamp wins
  manualResolution, // User must choose
}

/// Conflict Type
enum ConflictType {
  createConflict, // Same record created on both sides
  updateConflict, // Same record updated on both sides
  deleteConflict, // Record deleted on one side, updated on other
  submitConflict, // Submit action conflict
  statusConflict, // Status change conflict
}

/// Conflict Resolution Result
class ConflictResolution {
  final ConflictType type;
  final String entityType;
  final String entityId;
  final Map<String, dynamic> localData;
  final Map<String, dynamic> serverData;
  final ConflictStrategy strategy;
  final Map<String, dynamic>? resolvedData;

  const ConflictResolution({
    required this.type,
    required this.entityType,
    required this.entityId,
    required this.localData,
    required this.serverData,
    required this.strategy,
    this.resolvedData,
  });

  bool get isResolved => resolvedData != null;

  ConflictResolution copyWith({
    ConflictType? type,
    String? entityType,
    String? entityId,
    Map<String, dynamic>? localData,
    Map<String, dynamic>? serverData,
    ConflictStrategy? strategy,
    Map<String, dynamic>? resolvedData,
  }) {
    return ConflictResolution(
      type: type ?? this.type,
      entityType: entityType ?? this.entityType,
      entityId: entityId ?? this.entityId,
      localData: localData ?? this.localData,
      serverData: serverData ?? this.serverData,
      strategy: strategy ?? this.strategy,
      resolvedData: resolvedData ?? this.resolvedData,
    );
  }
}

/// Conflict Resolution Service
class ConflictResolutionService {
  final AppDatabase db;

  ConflictResolutionService({required this.db});

  // ===========================================================================
  // CONFLICT DETECTION
  // ===========================================================================

  /// Detect conflicts between local and server data
  Future<List<ConflictResolution>> detectConflicts({
    required List<Map<String, dynamic>> localItems,
    required List<dynamic> serverItems,
    required String entityType,
  }) async {
    final conflicts = <ConflictResolution>[];

    // Create maps for easy lookup
    final serverMap = {for (var item in serverItems) item['id']: item};

    // Check each local item against server
    for (final localItem in localItems) {
      final id = localItem['id'];
      final serverItem = serverMap[id];

      if (serverItem == null) {
        // Local item not found on server
        // This is normal for new local-only items, not a conflict
        continue;
      }

      // Check for conflicts
      final conflict = _checkForConflict(
        entityType: entityType,
        entityId: id,
        localData: localItem,
        serverData: serverItem,
      );

      if (conflict != null) {
        conflicts.add(conflict);
      }
    }

    return conflicts;
  }

  /// Check if two versions of the same record conflict
  ConflictResolution? _checkForConflict({
    required String entityType,
    required String entityId,
    required Map<String, dynamic> localData,
    required Map<String, dynamic> serverData,
  }) {
    final localUpdatedAt = DateTime.tryParse(localData['updated_at'] ?? '');
    final serverUpdatedAt = DateTime.tryParse(serverData['updated_at'] ?? '');

    // If we don't have timestamps, can't detect conflicts
    if (localUpdatedAt == null || serverUpdatedAt == null) {
      return null;
    }

    // No conflict if server is newer (we already have latest data)
    if (serverUpdatedAt.isAfter(localUpdatedAt)) {
      return null;
    }

    // Check if local was modified while server was also modified
    if (localUpdatedAt.isAtSameMomentAs(serverUpdatedAt) ||
        localUpdatedAt.isAfter(serverUpdatedAt)) {
      // Check specific fields based on entity type
      return _checkEntitySpecificConflict(
        entityType: entityType,
        entityId: entityId,
        localData: localData,
        serverData: serverData,
        localUpdatedAt: localUpdatedAt,
        serverUpdatedAt: serverUpdatedAt,
      );
    }

    return null;
  }

  /// Check entity-specific conflicts
  ConflictResolution? _checkEntitySpecificConflict({
    required String entityType,
    required String entityId,
    required Map<String, dynamic> localData,
    required Map<String, dynamic> serverData,
    required DateTime localUpdatedAt,
    required DateTime serverUpdatedAt,
  }) {
    switch (entityType) {
      case 'waste_record':
        return _checkWasteRecordConflict(
          entityId: entityId,
          localData: localData,
          serverData: serverData,
        );

      case 'transportation':
        return _checkTransportationConflict(
          entityId: entityId,
          localData: localData,
          serverData: serverData,
        );

      default:
        // Generic timestamp-based conflict
        return ConflictResolution(
          type: ConflictType.updateConflict,
          entityType: entityType,
          entityId: entityId,
          localData: localData,
          serverData: serverData,
          strategy: ConflictStrategy.timestampWins,
        );
    }
  }

  /// Check waste record specific conflicts
  ConflictResolution? _checkWasteRecordConflict({
    required String entityId,
    required Map<String, dynamic> localData,
    required Map<String, dynamic> serverData,
  }) {
    final localStatus = localData['status'];
    final serverStatus = serverData['status'];

    // Status conflicts need special handling
    if (localStatus != serverStatus) {
      // If local is draft and server is submitted/approved/rejected
      if (localStatus == 'draft' &&
          (serverStatus == 'submitted' ||
              serverStatus == 'approved' ||
              serverStatus == 'rejected')) {
        // Server wins - user needs to pull latest changes
        return ConflictResolution(
          type: ConflictType.statusConflict,
          entityType: 'waste_record',
          entityId: entityId,
          localData: localData,
          serverData: serverData,
          strategy: ConflictStrategy.serverWins,
        );
      }

      // If local is submitted/approved and server is different
      if (localStatus == 'submitted' || localStatus == 'approved') {
        // This is a critical conflict - needs manual resolution
        return ConflictResolution(
          type: ConflictType.statusConflict,
          entityType: 'waste_record',
          entityId: entityId,
          localData: localData,
          serverData: serverData,
          strategy: ConflictStrategy.manualResolution,
        );
      }
    }

    return null;
  }

  /// Check transportation specific conflicts
  ConflictResolution? _checkTransportationConflict({
    required String entityId,
    required Map<String, dynamic> localData,
    required Map<String, dynamic> serverData,
  }) {
    final localStatus = localData['status'];
    final serverStatus = serverData['status'];

    // Similar logic to waste records
    if (localStatus != serverStatus) {
      // If server is in a more advanced state, server wins
      if (_isMoreAdvancedStatus(serverStatus, localStatus)) {
        return ConflictResolution(
          type: ConflictType.statusConflict,
          entityType: 'transportation',
          entityId: entityId,
          localData: localData,
          serverData: serverData,
          strategy: ConflictStrategy.serverWins,
        );
      }
    }

    return null;
  }

  // ===========================================================================
  // CONFLICT RESOLUTION
  // ===========================================================================

  /// Resolve conflict using the specified strategy
  Map<String, dynamic>? resolveConflict(ConflictResolution conflict) {
    switch (conflict.strategy) {
      case ConflictStrategy.serverWins:
        return conflict.serverData;

      case ConflictStrategy.clientWins:
        return conflict.localData;

      case ConflictStrategy.timestampWins:
        final localUpdatedAt = DateTime.tryParse(conflict.localData['updated_at'] ?? '');
        final serverUpdatedAt = DateTime.tryParse(conflict.serverData['updated_at'] ?? '');

        if (localUpdatedAt != null && serverUpdatedAt != null) {
          return localUpdatedAt.isAfter(serverUpdatedAt)
              ? conflict.localData
              : conflict.serverData;
        }
        return conflict.serverData; // Default to server

      case ConflictStrategy.manualResolution:
        // Can't auto-resolve - return null to indicate user intervention needed
        return null;
    }
  }

  /// Get recommended resolution strategy for a conflict
  ConflictStrategy getRecommendedStrategy(ConflictResolution conflict) {
    switch (conflict.type) {
      case ConflictType.statusConflict:
        // For status conflicts, usually server wins unless it's a draft
        final localStatus = conflict.localData['status'];
        if (localStatus == 'draft') {
          return ConflictStrategy.serverWins;
        }
        return ConflictStrategy.manualResolution;

      case ConflictType.updateConflict:
        // For update conflicts, use timestamp-based
        return ConflictStrategy.timestampWins;

      case ConflictType.createConflict:
        // For create conflicts, need manual resolution
        return ConflictStrategy.manualResolution;

      case ConflictType.deleteConflict:
        // For delete conflicts, delete wins
        return ConflictStrategy.serverWins;

      case ConflictType.submitConflict:
        // For submit conflicts, need manual resolution
        return ConflictStrategy.manualResolution;
    }
  }

  // ===========================================================================
  // UTILITY METHODS
  // ===========================================================================

  /// Check if status1 is more advanced than status2
  bool _isMoreAdvancedStatus(String status1, String status2) {
    final statusOrder = {
      'draft': 0,
      'pending': 1,
      'submitted': 2,
      'approved': 3,
      'rejected': 4,
      'dispatched': 3,
      'delivered': 4,
      'cancelled': 5,
    };

    final order1 = statusOrder[status1] ?? 0;
    final order2 = statusOrder[status2] ?? 0;

    return order1 > order2;
  }

  /// Merge data from local and server (for complex conflicts)
  Map<String, dynamic> mergeData({
    required Map<String, dynamic> localData,
    required Map<String, dynamic> serverData,
    required List<String> localPriorityFields,
  }) {
    final merged = Map<String, dynamic>.from(serverData);

    // Override with local priority fields
    for (final field in localPriorityFields) {
      if (localData.containsKey(field)) {
        merged[field] = localData[field];
      }
    }

    return merged;
  }

  /// Generate conflict description for user
  String getConflictDescription(ConflictResolution conflict) {
    switch (conflict.type) {
      case ConflictType.statusConflict:
        return 'Status conflict: Local is "${conflict.localData['status']}", server is "${conflict.serverData['status']}"';

      case ConflictType.updateConflict:
        return 'Update conflict: Record was modified on both devices';

      case ConflictType.createConflict:
        return 'Create conflict: Same record created on both devices';

      case ConflictType.deleteConflict:
        return 'Delete conflict: Record was deleted on one device and updated on another';

      case ConflictType.submitConflict:
        return 'Submit conflict: Submit action needs resolution';
    }
  }

  /// Log conflict for debugging
  void logConflict(ConflictResolution conflict) {
    if (kDebugMode) {
      print('=== Conflict Detected ===');
      print('Type: ${conflict.type}');
      print('Entity: ${conflict.entityType}/${conflict.entityId}');
      print('Strategy: ${conflict.strategy}');
      print('Description: ${getConflictDescription(conflict)}');
      print('========================');
    }
  }
}
