import 'package:drift/drift.dart';
import '../local_database.dart';

/// Data Access Object for Reference Data (Waste Types, Vendors)
part 'reference_dao.g.dart';

@DriftAccessor(tables: [WasteTypes, Vendors])
class ReferenceDao extends DatabaseAccessor<AppDatabase> with _$ReferenceDaoMixin {
  ReferenceDao(super.db);

  // ===========================================================================
  // WASTE TYPES METHODS
  // ===========================================================================

  // Get all waste types
  Future<List<WasteType>> getAllWasteTypes() {
    return (select(wasteTypes)
          ..where((tbl) => tbl.isActive.equals(true))
          ..orderBy([(tbl) => OrderingTerm.asc(tbl.name)]))
        .get();
  }

  // Get waste type by ID
  Future<WasteType?> getWasteTypeById(String id) {
    return (select(wasteTypes)..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
  }

  // Get waste type by code
  Future<WasteType?> getWasteTypeByCode(String code) {
    return (select(wasteTypes)..where((tbl) => tbl.code.equals(code))).getSingleOrNull();
  }

  // Save or update waste type
  Future<void> saveWasteType(WasteType wasteType) {
    return into(wasteTypes).insertOnConflictUpdate(wasteType);
  }

  // Save multiple waste types (bulk insert/update)
  Future<void> saveWasteTypes(List<WasteType> wasteTypesList) {
    return batch((batch) {
      batch.insertAllOnConflictUpdate(wasteTypes, wasteTypesList);
    });
  }

  // Delete waste type
  Future<bool> deleteWasteType(String id) async {
    final affectedRows =
        await (delete(wasteTypes)..where((tbl) => tbl.id.equals(id))).go();
    return affectedRows > 0;
  }

  // Soft delete waste type (set isActive = false)
  Future<bool> softDeleteWasteType(String id) async {
    final affectedRows = await (update(wasteTypes)
          ..where((tbl) => tbl.id.equals(id)))
        .write(const WasteTypesCompanion(isActive: Value(false)));
    return affectedRows > 0;
  }

  // ===========================================================================
  // VENDORS METHODS
  // ===========================================================================

  // Get all vendors
  Future<List<Vendor>> getAllVendors() {
    return (select(vendors)
          ..where((tbl) => tbl.isActive.equals(true))
          ..orderBy([(tbl) => OrderingTerm.asc(tbl.name)]))
        .get();
  }

  // Get vendor by ID
  Future<Vendor?> getVendorById(String id) {
    return (select(vendors)..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
  }

  // Get vendor by code
  Future<Vendor?> getVendorByCode(String code) {
    return (select(vendors)..where((tbl) => tbl.code.equals(code))).getSingleOrNull();
  }

  // Search vendors by name
  Future<List<Vendor>> searchVendors(String query) {
    final pattern = '%$query%';
    return (select(vendors)
          ..where((tbl) => tbl.name.like(pattern) & tbl.isActive.equals(true))
          ..orderBy([(tbl) => OrderingTerm.asc(tbl.name)]))
        .get();
  }

  // Save or update vendor
  Future<void> saveVendor(Vendor vendor) {
    return into(vendors).insertOnConflictUpdate(vendor);
  }

  // Save multiple vendors (bulk insert/update)
  Future<void> saveVendors(List<Vendor> vendorList) {
    return batch((batch) {
      batch.insertAllOnConflictUpdate(vendors, vendorList);
    });
  }

  // Delete vendor
  Future<bool> deleteVendor(String id) async {
    final affectedRows =
        await (delete(vendors)..where((tbl) => tbl.id.equals(id))).go();
    return affectedRows > 0;
  }

  // Soft delete vendor (set isActive = false)
  Future<bool> softDeleteVendor(String id) async {
    final affectedRows = await (update(vendors)
          ..where((tbl) => tbl.id.equals(id)))
        .write(const VendorsCompanion(isActive: Value(false)));
    return affectedRows > 0;
  }

  // ===========================================================================
  // UTILITY METHODS
  // ===========================================================================

  // Check if reference data needs refresh (stale data)
  Future<bool> isReferenceDataStale({Duration maxAge = const Duration(hours: 24)}) async {
    final wasteTypeCount = await (selectOnly(wasteTypes)
          ..addColumns([wasteTypes.id.count()]))
        .map((row) => row.read(wasteTypes.id.count()) ?? 0)
        .getSingle();
    final vendorCount = await (selectOnly(vendors)
          ..addColumns([vendors.id.count()]))
        .map((row) => row.read(vendors.id.count()) ?? 0)
        .getSingle();

    if (wasteTypeCount == 0 || vendorCount == 0) {
      return true; // No data, needs refresh
    }

    // Check age of most recently updated item
    final latestWasteType = await (select(wasteTypes)
          ..orderBy([(tbl) => OrderingTerm.desc(tbl.updatedAt)])
          ..limit(1))
        .getSingleOrNull();

    final latestVendor = await (select(vendors)
          ..orderBy([(tbl) => OrderingTerm.desc(tbl.updatedAt)])
          ..limit(1))
        .getSingleOrNull();

    if (latestWasteType == null || latestVendor == null) {
      return true;
    }

    final now = DateTime.now();
    final wasteTypeAge = now.difference(latestWasteType.updatedAt);
    final vendorAge = now.difference(latestVendor.updatedAt);

    return wasteTypeAge > maxAge || vendorAge > maxAge;
  }

  // Clear all reference data (for testing/debugging)
  Future<void> clearAllReferenceData() async {
    await delete(wasteTypes).go();
    await delete(vendors).go();
  }
}
