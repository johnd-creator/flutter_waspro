import 'dart:convert';
import 'dart:math';

import '../../models/auth_model.dart' as api;
import '../../models/waste_record_model.dart';
import '../../models/transportation_model.dart';
import '../../../core/storage/local_database.dart' as db;

/// Model Mapper Utility
///
/// Converts between API models and database entities
/// Handles bidirectional mapping with null safety
class ModelMapper {
  // ===========================================================================
  // USER & ORGANIZATION MAPPERS
  // ===========================================================================

  /// Map API User to DB User
  static db.User toDbUser(api.User apiUser) {
    return db.User(
      id: apiUser.id,
      name: apiUser.name,
      email: apiUser.email,
      avatar: apiUser.avatar,
      organizationId: '', // Will be set from context
      roleId: '', // Will be set from context
      roleName: '', // Will be set from context
      roleSlug: '', // Will be set from context
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }

  /// Map API Organization to DB Organization
  static db.Organization toDbOrganization(api.Organization apiOrg) {
    return db.Organization(
      id: apiOrg.id,
      name: apiOrg.name,
      code: apiOrg.code,
      address: null,
      phone: null,
      email: null,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }

  /// Map API WasteType to DB WasteType
  static db.WasteType toDbWasteType(api.WasteType apiWasteType) {
    return db.WasteType(
      id: apiWasteType.id,
      name: apiWasteType.name,
      code: apiWasteType.code,
      description: apiWasteType.description,
      isActive: apiWasteType.isActive,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }

  /// Map API Vendor to DB Vendor
  static db.Vendor toDbVendor(api.Vendor apiVendor) {
    return db.Vendor(
      id: apiVendor.id,
      name: apiVendor.name,
      code: apiVendor.code,
      address: apiVendor.address,
      phone: apiVendor.phone,
      email: apiVendor.email,
      isActive: apiVendor.isActive,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }

  // ===========================================================================
  // WASTE RECORD MAPPERS
  // ===========================================================================

  /// Map API WasteRecordModel to DB WasteRecord
  static db.WasteRecord toDbWasteRecord(
    WasteRecordModel apiRecord, {
    bool isSynced = true,
    bool isLocalOnly = false,
  }) {
    return db.WasteRecord(
      id: apiRecord.id,
      recordNumber: apiRecord.recordNumber,
      date: apiRecord.date,
      status: apiRecord.status,
      quantity: apiRecord.quantity,
      unit: apiRecord.unit,
      source: apiRecord.source,
      description: apiRecord.description,
      notes: apiRecord.notes,
      wasteTypeId: apiRecord.wasteType.id,
      createdBy: apiRecord.createdBy.id,
      submittedBy: apiRecord.submittedBy?.id,
      approvedBy: apiRecord.approvedBy?.id,
      createdAt: apiRecord.createdAt,
      updatedAt: apiRecord.updatedAt,
      submittedAt: apiRecord.submittedAt,
      approvedAt: apiRecord.approvedAt,
      isSynced: isSynced,
      syncedAt: isSynced ? DateTime.now() : null,
      isLocalOnly: isLocalOnly,
    );
  }

  /// Map DB WasteRecord to API-like structure (for UI)
  static Map<String, dynamic> dbWasteRecordToJson(db.WasteRecord dbRecord) {
    return {
      'id': dbRecord.id,
      'recordNumber': dbRecord.recordNumber,
      'date': dbRecord.date.toIso8601String(),
      'status': dbRecord.status,
      'quantity': dbRecord.quantity,
      'unit': dbRecord.unit,
      'source': dbRecord.source,
      'description': dbRecord.description,
      'notes': dbRecord.notes,
      'wasteTypeId': dbRecord.wasteTypeId,
      'createdBy': dbRecord.createdBy,
      'submittedBy': dbRecord.submittedBy,
      'approvedBy': dbRecord.approvedBy,
      'createdAt': dbRecord.createdAt.toIso8601String(),
      'updatedAt': dbRecord.updatedAt.toIso8601String(),
      'submittedAt': dbRecord.submittedAt?.toIso8601String(),
      'approvedAt': dbRecord.approvedAt?.toIso8601String(),
      'isSynced': dbRecord.isSynced,
      'syncedAt': dbRecord.syncedAt?.toIso8601String(),
      'isLocalOnly': dbRecord.isLocalOnly,
    };
  }

  /// Create local draft WasteRecord
  static db.WasteRecord createLocalDraftWasteRecord({
    required String id,
    required String recordNumber,
    required DateTime date,
    required double quantity,
    required String unit,
    required String source,
    String? description,
    String? notes,
    required String wasteTypeId,
    required String createdBy,
  }) {
    final now = DateTime.now();
    return db.WasteRecord(
      id: id,
      recordNumber: recordNumber,
      date: date,
      status: 'draft',
      quantity: quantity,
      unit: unit,
      source: source,
      description: description,
      notes: notes,
      wasteTypeId: wasteTypeId,
      createdBy: createdBy,
      submittedBy: null,
      approvedBy: null,
      createdAt: now,
      updatedAt: now,
      submittedAt: null,
      approvedAt: null,
      isSynced: false,
      syncedAt: null,
      isLocalOnly: true,
    );
  }

  // ===========================================================================
  // TRANSPORTATION MAPPERS
  // ===========================================================================

  /// Map API TransportationModel to DB Transportation
  static db.Transportation toDbTransportation(
    TransportationModel apiTransportation, {
    bool isSynced = true,
    bool isLocalOnly = false,
  }) {
    return db.Transportation(
      id: apiTransportation.id,
      transportationNumber: apiTransportation.transportationNumber,
      date: apiTransportation.date,
      status: apiTransportation.status,
      quantity: apiTransportation.quantity,
      unit: apiTransportation.unit,
      wasteRecordId: apiTransportation.wasteRecord.id,
      vendorId: apiTransportation.vendor.id,
      createdBy: apiTransportation.createdBy.id,
      dispatchedBy: apiTransportation.dispatchedBy?.id,
      deliveredBy: apiTransportation.deliveredBy?.id,
      createdAt: apiTransportation.createdAt,
      updatedAt: apiTransportation.updatedAt,
      dispatchedAt: apiTransportation.dispatchedAt,
      deliveredAt: apiTransportation.deliveredAt,
      cancelledAt: apiTransportation.cancelledAt,
      isSynced: isSynced,
      syncedAt: isSynced ? DateTime.now() : null,
      isLocalOnly: isLocalOnly,
    );
  }

  /// Map DB Transportation to API-like structure (for UI)
  static Map<String, dynamic> dbTransportationToJson(db.Transportation dbTransportation) {
    return {
      'id': dbTransportation.id,
      'transportationNumber': dbTransportation.transportationNumber,
      'date': dbTransportation.date.toIso8601String(),
      'status': dbTransportation.status,
      'quantity': dbTransportation.quantity,
      'unit': dbTransportation.unit,
      'wasteRecordId': dbTransportation.wasteRecordId,
      'vendorId': dbTransportation.vendorId,
      'createdBy': dbTransportation.createdBy,
      'dispatchedBy': dbTransportation.dispatchedBy,
      'deliveredBy': dbTransportation.deliveredBy,
      'createdAt': dbTransportation.createdAt.toIso8601String(),
      'updatedAt': dbTransportation.updatedAt.toIso8601String(),
      'dispatchedAt': dbTransportation.dispatchedAt?.toIso8601String(),
      'deliveredAt': dbTransportation.deliveredAt?.toIso8601String(),
      'cancelledAt': dbTransportation.cancelledAt?.toIso8601String(),
      'isSynced': dbTransportation.isSynced,
      'syncedAt': dbTransportation.syncedAt?.toIso8601String(),
      'isLocalOnly': dbTransportation.isLocalOnly,
    };
  }

  /// Create local draft Transportation
  static db.Transportation createLocalDraftTransportation({
    required String id,
    required String transportationNumber,
    required DateTime date,
    required double quantity,
    required String unit,
    required String wasteRecordId,
    required String vendorId,
    required String createdBy,
  }) {
    final now = DateTime.now();
    return db.Transportation(
      id: id,
      transportationNumber: transportationNumber,
      date: date,
      status: 'pending',
      quantity: quantity,
      unit: unit,
      wasteRecordId: wasteRecordId,
      vendorId: vendorId,
      createdBy: createdBy,
      dispatchedBy: null,
      deliveredBy: null,
      createdAt: now,
      updatedAt: now,
      dispatchedAt: null,
      deliveredAt: null,
      cancelledAt: null,
      isSynced: false,
      syncedAt: null,
      isLocalOnly: true,
    );
  }

  // ===========================================================================
  // SYNC QUEUE MAPPERS
  // ===========================================================================

  /// Create sync queue item for create operation
  static db.SyncQueueItem createSyncQueueItem({
    required String id,
    required String entityType,
    required String entityId,
    required String action,
    required Map<String, dynamic> payload,
  }) {
    return db.SyncQueueItem(
      id: id,
      entityType: entityType,
      entityId: entityId,
      action: action,
      payload: jsonEncode(payload),
      attempts: 0,
      lastError: null,
      createdAt: DateTime.now(),
      processedAt: null,
      isProcessed: false,
    );
  }

  // ===========================================================================
  // UTILITY METHODS
  // ===========================================================================

  /// Generate UUID for local entities
  static String generateUuid() {
    return '${DateTime.now().millisecondsSinceEpoch}_${Random().nextInt(10000)}';
  }

  /// Check if record needs sync
  static bool needsSync(dynamic record) {
    if (record is db.WasteRecord) {
      return !record.isSynced || record.isLocalOnly;
    } else if (record is db.Transportation) {
      return !record.isSynced || record.isLocalOnly;
    }
    return false;
  }

  static WasteRecordModel toApiWasteRecord(db.WasteRecord record) {
    return WasteRecordModel(
      id: record.id,
      recordNumber: record.recordNumber,
      date: record.date,
      status: record.status,
      quantity: record.quantity,
      unit: record.unit,
      source: record.source,
      description: record.description,
      notes: record.notes,
      wasteType: api.WasteType(
        id: record.wasteTypeId,
        name: 'Unknown Waste Type',
        code: record.wasteTypeId,
      ),
      createdBy: api.User(
        id: record.createdBy,
        name: 'Unknown User',
        email: '',
      ),
      submittedBy: record.submittedBy != null
          ? api.User(id: record.submittedBy!, name: 'Unknown User', email: '')
          : null,
      approvedBy: record.approvedBy != null
          ? api.User(id: record.approvedBy!, name: 'Unknown User', email: '')
          : null,
      submittedAt: record.submittedAt,
      approvedAt: record.approvedAt,
      createdAt: record.createdAt,
      updatedAt: record.updatedAt,
      allowedActions: const [],
    );
  }

  static TransportationModel toApiTransportation(db.Transportation transportation) {
    return TransportationModel(
      id: transportation.id,
      transportationNumber: transportation.transportationNumber,
      date: transportation.date,
      status: transportation.status,
      quantity: transportation.quantity,
      unit: transportation.unit,
      wasteRecord: WasteRecordForTransportation(
        id: transportation.wasteRecordId,
        recordNumber: transportation.wasteRecordId,
        date: transportation.date,
        quantity: transportation.quantity,
        unit: transportation.unit,
        source: '',
        wasteType: const api.WasteType(id: 'unknown', name: 'Unknown', code: 'unknown'),
      ),
      vendor: api.Vendor(
        id: transportation.vendorId,
        name: 'Unknown Vendor',
        code: transportation.vendorId,
      ),
      createdBy: api.User(
        id: transportation.createdBy,
        name: 'Unknown User',
        email: '',
      ),
      dispatchedBy: transportation.dispatchedBy != null
          ? api.User(id: transportation.dispatchedBy!, name: 'Unknown User', email: '')
          : null,
      deliveredBy: transportation.deliveredBy != null
          ? api.User(id: transportation.deliveredBy!, name: 'Unknown User', email: '')
          : null,
      dispatchedAt: transportation.dispatchedAt,
      deliveredAt: transportation.deliveredAt,
      cancelledAt: transportation.cancelledAt,
      createdAt: transportation.createdAt,
      updatedAt: transportation.updatedAt,
      allowedActions: const [],
    );
  }

  /// Calculate sync priority (lower = higher priority)
  static int calculateSyncPriority(String action) {
    switch (action) {
      case 'delete':
        return 1; // Highest priority
      case 'update':
        return 2;
      case 'create':
        return 3;
      default:
        return 4;
    }
  }
}

/// Random number generator for UUID generation
