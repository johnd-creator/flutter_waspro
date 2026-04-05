import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'dart:io';
import 'dao/reference_dao.dart';
import 'dao/sync_dao.dart';
import 'dao/transportation_dao.dart';
import 'dao/user_dao.dart';
import 'dao/waste_record_dao.dart';

part 'local_database.g.dart';

/// Local Database for Waspro Mobile App
///
/// Using Drift (SQLite) for offline-first data storage
/// Supports sync queue, caching, and local data management

@DriftDatabase(tables: [
  Users,
  Organizations,
  WasteRecords,
  Transportations,
  WasteTypes,
  Vendors,
  SyncQueue,
  SyncLogs,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
      },
      onUpgrade: (Migrator m, int from, int to) async {
        // Future migrations will be handled here
        // Example:
        // if (from == 1 && to == 2) {
        //   await m.addColumn(wasteRecords, newField);
        // }
      },
    );
  }

  late final UserDao userDao = UserDao(this);
  late final WasteRecordDao wasteRecordDao = WasteRecordDao(this);
  late final TransportationDao transportationDao = TransportationDao(this);
  late final ReferenceDao referenceDao = ReferenceDao(this);
  late final SyncDao syncDao = SyncDao(this);
}

final databaseProvider = Provider<AppDatabase>((ref) {
  final database = AppDatabase();
  ref.onDispose(database.close);
  return database;
});

/// Open database connection
LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'waspro.db'));
    return NativeDatabase.createInBackground(file);
  });
}

// ============================================================================
// TABLE DEFINITIONS
// ============================================================================

/// Users table - local cache of user data
@DataClassName('User')
class Users extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get email => text()();
  TextColumn? get avatar => text().nullable()();
  TextColumn get organizationId => text()();
  TextColumn get roleId => text()();
  TextColumn get roleName => text()();
  TextColumn get roleSlug => text()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Organizations table - local cache of organization data
@DataClassName('Organization')
class Organizations extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get code => text()();
  TextColumn? get address => text().nullable()();
  TextColumn? get phone => text().nullable()();
  TextColumn? get email => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Waste Records table - main data + local drafts
@DataClassName('WasteRecord')
class WasteRecords extends Table {
  TextColumn get id => text()();
  TextColumn get recordNumber => text()();
  DateTimeColumn get date => dateTime()();
  TextColumn get status => text()(); // draft, submitted, approved, rejected
  RealColumn get quantity => real()();
  TextColumn get unit => text()();
  TextColumn get source => text()();
  TextColumn? get description => text().nullable()();
  TextColumn? get notes => text().nullable()();

  // Foreign keys
  TextColumn get wasteTypeId => text()();
  TextColumn get createdBy => text()();
  TextColumn? get submittedBy => text().nullable()();
  TextColumn? get approvedBy => text().nullable()();

  // Timestamps
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn? get submittedAt => dateTime().nullable()();
  DateTimeColumn? get approvedAt => dateTime().nullable()();

  // Sync fields
  BoolColumn get isSynced => boolean().withDefault(const Constant(false))();
  DateTimeColumn? get syncedAt => dateTime().nullable()();

  // Local only (not in API)
  BoolColumn get isLocalOnly => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

/// Transportations table
@DataClassName('Transportation')
class Transportations extends Table {
  TextColumn get id => text()();
  TextColumn get transportationNumber => text()();
  DateTimeColumn get date => dateTime()();
  TextColumn get status => text()(); // pending, dispatched, delivered, cancelled
  RealColumn get quantity => real()();
  TextColumn get unit => text()();

  // Foreign keys
  TextColumn get wasteRecordId => text()();
  TextColumn get vendorId => text()();
  TextColumn get createdBy => text()();
  TextColumn? get dispatchedBy => text().nullable()();
  TextColumn? get deliveredBy => text().nullable()();

  // Timestamps
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn? get dispatchedAt => dateTime().nullable()();
  DateTimeColumn? get deliveredAt => dateTime().nullable()();
  DateTimeColumn? get cancelledAt => dateTime().nullable()();

  // Sync fields
  BoolColumn get isSynced => boolean().withDefault(const Constant(false))();
  DateTimeColumn? get syncedAt => dateTime().nullable()();

  // Local only
  BoolColumn get isLocalOnly => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

/// Waste Types table - reference data
@DataClassName('WasteType')
class WasteTypes extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get code => text()();
  TextColumn? get description => text().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Vendors table - reference data
@DataClassName('Vendor')
class Vendors extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get code => text()();
  TextColumn? get address => text().nullable()();
  TextColumn? get phone => text().nullable()();
  TextColumn? get email => text().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Sync Queue table - tracks pending sync operations
@DataClassName('SyncQueueItem')
class SyncQueue extends Table {
  TextColumn get id => text()();
  TextColumn get entityType => text()(); // waste_record, transportation, etc.
  TextColumn get entityId => text()();
  TextColumn get action => text()(); // create, update, delete
  TextColumn get payload => text()(); // JSON payload

  // Sync tracking
  IntColumn get attempts => integer().withDefault(const Constant(0))();
  TextColumn? get lastError => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn? get processedAt => dateTime().nullable()();
  BoolColumn get isProcessed => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

/// Sync Logs table - tracks sync history
@DataClassName('SyncLog')
class SyncLogs extends Table {
  TextColumn get id => text()();
  TextColumn get type => text()(); // full_sync, incremental_sync, single_sync
  IntColumn get totalItems => integer()();
  IntColumn get successCount => integer()();
  IntColumn get failureCount => integer()();
  TextColumn? get errorMessage => text().nullable()();
  DateTimeColumn get startedAt => dateTime()();
  DateTimeColumn? get completedAt => dateTime().nullable()();
  BoolColumn get isSuccessful => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}
