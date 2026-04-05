import 'package:drift/drift.dart';
import '../local_database.dart';

/// Data Access Object for Waste Record operations
part 'waste_record_dao.g.dart';

@DriftAccessor(tables: [WasteRecords, WasteTypes])
class WasteRecordDao extends DatabaseAccessor<AppDatabase> with _$WasteRecordDaoMixin {
  WasteRecordDao(super.db);

  // Get all waste records
  Future<List<WasteRecord>> getAllWasteRecords() {
    return select(wasteRecords).get();
  }

  // Get waste records by status
  Future<List<WasteRecord>> getWasteRecordsByStatus(String status) {
    return (select(wasteRecords)..where((tbl) => tbl.status.equals(status))).get();
  }

  // Get waste records by user
  Future<List<WasteRecord>> getWasteRecordsByUser(String userId) {
    return (select(wasteRecords)..where((tbl) => tbl.createdBy.equals(userId))).get();
  }

  // Get waste records pending sync
  Future<List<WasteRecord>> getPendingSyncWasteRecords() {
    return (select(wasteRecords)..where((tbl) => tbl.isSynced.equals(false))).get();
  }

  // Get waste record by ID
  Future<WasteRecord?> getWasteRecordById(String id) {
    return (select(wasteRecords)..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
  }

  // Get waste record with waste type
  Future<WasteRecordWithWasteType?> getWasteRecordWithWasteType(String id) {
    final query = select(wasteRecords).join([
      innerJoin(wasteTypes, wasteTypes.id.equalsExp(wasteRecords.wasteTypeId)),
    ])..where(wasteRecords.id.equals(id));

    return query.getSingleOrNull().then((result) {
      if (result == null) return null;
      return WasteRecordWithWasteType(
        wasteRecord: result.readTable(wasteRecords),
        wasteType: result.readTable(wasteTypes),
      );
    });
  }

  // Save or update waste record
  Future<void> saveWasteRecord(WasteRecord record) {
    return into(wasteRecords).insertOnConflictUpdate(record);
  }

  // Delete waste record
  Future<bool> deleteWasteRecord(String id) async {
    final affectedRows =
        await (delete(wasteRecords)..where((tbl) => tbl.id.equals(id))).go();
    return affectedRows > 0;
  }

  // Update waste record status
  Future<bool> updateWasteRecordStatus(String id, String status, {String? approvedBy}) async {
    final affectedRows = await (update(wasteRecords)..where((tbl) => tbl.id.equals(id)))
        .write(WasteRecordsCompanion(
      status: Value(status),
      approvedBy: Value(approvedBy),
      approvedAt: status == 'approved' ? Value(DateTime.now()) : const Value.absent(),
      updatedAt: Value(DateTime.now()),
    ));
    return affectedRows > 0;
  }

  // Mark as synced
  Future<bool> markAsSynced(String id) async {
    final affectedRows = await (update(wasteRecords)..where((tbl) => tbl.id.equals(id)))
        .write(WasteRecordsCompanion(
      isSynced: const Value(true),
      syncedAt: Value(DateTime.now()),
    ));
    return affectedRows > 0;
  }

  // Count records by status
  Future<int> countByStatus(String status) {
    final query = selectOnly(wasteRecords)
      ..addColumns([wasteRecords.id.count()])
      ..where(wasteRecords.status.equals(status));
    return query.map((row) => row.read(wasteRecords.id.count()) ?? 0).getSingle();
  }

  // Get draft records
  Future<List<WasteRecord>> getDraftRecords(String userId) {
    return (select(wasteRecords)
          ..where((tbl) =>
              tbl.status.equals('draft') & tbl.createdBy.equals(userId) & tbl.isLocalOnly.equals(true))
          ..orderBy([(tbl) => OrderingTerm.desc(tbl.updatedAt)]))
        .get();
  }
}

/// Waste Record with Waste Type relationship
class WasteRecordWithWasteType {
  final WasteRecord wasteRecord;
  final WasteType wasteType;

  WasteRecordWithWasteType({required this.wasteRecord, required this.wasteType});
}
