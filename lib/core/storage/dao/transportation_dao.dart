import 'package:drift/drift.dart';
import '../local_database.dart';

/// Data Access Object for Transportation operations
part 'transportation_dao.g.dart';

@DriftAccessor(tables: [Transportations, WasteRecords, Vendors])
class TransportationDao extends DatabaseAccessor<AppDatabase> with _$TransportationDaoMixin {
  TransportationDao(super.db);

  // Get all transportations
  Future<List<Transportation>> getAllTransportations() {
    return select(transportations).get();
  }

  // Get transportations by status
  Future<List<Transportation>> getTransportationsByStatus(String status) {
    return (select(transportations)..where((tbl) => tbl.status.equals(status))).get();
  }

  // Get transportations by user
  Future<List<Transportation>> getTransportationsByUser(String userId) {
    return (select(transportations)..where((tbl) => tbl.createdBy.equals(userId))).get();
  }

  // Get transportations pending sync
  Future<List<Transportation>> getPendingSyncTransportations() {
    return (select(transportations)..where((tbl) => tbl.isSynced.equals(false))).get();
  }

  // Get transportation by ID
  Future<Transportation?> getTransportationById(String id) {
    return (select(transportations)..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
  }

  // Get transportation with relationships
  Future<TransportationWithRelations?> getTransportationWithRelations(String id) {
    final query = select(transportations).join([
      innerJoin(wasteRecords, wasteRecords.id.equalsExp(transportations.wasteRecordId)),
      innerJoin(vendors, vendors.id.equalsExp(transportations.vendorId)),
    ])..where(transportations.id.equals(id));

    return query.getSingleOrNull().then((result) {
      if (result == null) return null;
      return TransportationWithRelations(
        transportation: result.readTable(transportations),
        wasteRecord: result.readTable(wasteRecords),
        vendor: result.readTable(vendors),
      );
    });
  }

  // Save or update transportation
  Future<void> saveTransportation(Transportation transportation) {
    return into(transportations).insertOnConflictUpdate(transportation);
  }

  // Delete transportation
  Future<bool> deleteTransportation(String id) async {
    final affectedRows =
        await (delete(transportations)..where((tbl) => tbl.id.equals(id))).go();
    return affectedRows > 0;
  }

  // Update transportation status
  Future<bool> updateTransportationStatus(String id, String status, {String? userId}) async {
    final now = DateTime.now();
    final companion = TransportationsCompanion(
      status: Value(status),
      updatedAt: Value(now),
    );

    // Set specific fields based on status
    final updatedCompanion = status == 'dispatched'
        ? companion.copyWith(
            dispatchedBy: Value(userId),
            dispatchedAt: Value(now),
          )
        : status == 'delivered'
            ? companion.copyWith(
                deliveredBy: Value(userId),
                deliveredAt: Value(now),
              )
            : status == 'cancelled'
                ? companion.copyWith(cancelledAt: Value(now))
                : companion;

    final affectedRows =
        await (update(transportations)..where((tbl) => tbl.id.equals(id))).write(updatedCompanion);
    return affectedRows > 0;
  }

  // Mark as synced
  Future<bool> markAsSynced(String id) async {
    final affectedRows = await (update(transportations)..where((tbl) => tbl.id.equals(id)))
        .write(TransportationsCompanion(
      isSynced: const Value(true),
      syncedAt: Value(DateTime.now()),
    ));
    return affectedRows > 0;
  }

  // Get available waste records for transportation (approved + remaining quantity)
  Future<List<WasteRecord>> getAvailableWasteRecords() {
    return (select(wasteRecords)
          ..where((tbl) => tbl.status.equals('approved'))
          ..orderBy([(tbl) => OrderingTerm.desc(tbl.date)]))
        .get();
  }

  // Get draft transportations
  Future<List<Transportation>> getDraftTransportations(String userId) {
    return (select(transportations)
          ..where((tbl) =>
              tbl.status.equals('pending') & tbl.createdBy.equals(userId) & tbl.isLocalOnly.equals(true))
          ..orderBy([(tbl) => OrderingTerm.desc(tbl.updatedAt)]))
        .get();
  }
}

/// Transportation with relationships
class TransportationWithRelations {
  final Transportation transportation;
  final WasteRecord wasteRecord;
  final Vendor vendor;

  TransportationWithRelations({
    required this.transportation,
    required this.wasteRecord,
    required this.vendor,
  });
}
