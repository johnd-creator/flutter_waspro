import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/base_repository.dart';
import '../../../../core/network/network_info.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/storage/dao/waste_record_dao.dart';
import '../../../../core/storage/local_database.dart';
import '../../../../shared/models/waste_record_model.dart';
import '../../../../shared/services/mappers/model_mapper.dart';
import '../../../../core/error/failures.dart';
import '../../sync/services/sync_queue_service.dart';

/// Waste Records Repository
///
/// Handles all waste record operations with offline-first support
/// - Fetches from API when online
/// - Falls back to local database when offline
/// - Queues write operations for sync
/// - Integrates with sync engine
final wasteRecordRepositoryProvider = Provider<WasteRecordRepository>((ref) {
  final db = ref.watch(databaseProvider);
  final networkInfo = ref.watch(networkInfoProvider);
  final apiClient = ref.watch(apiClientProvider);
  final syncQueueService = ref.watch(syncQueueServiceProvider);

  return WasteRecordRepository._(
    db: db,
    networkInfo: networkInfo,
    apiClient: apiClient,
    syncQueueService: syncQueueService,
  );
});

class WasteRecordRepository extends BaseRepository {
  final AppDatabase db;
  final SyncQueueService syncQueueService;

  WasteRecordRepository._({
    required this.db,
    required super.networkInfo,
    required super.apiClient,
    required this.syncQueueService,
  });

  WasteRecordDao get _dao => db.wasteRecordDao;

  // ===========================================================================
  // FETCH OPERATIONS
  // ===========================================================================

  /// Get all waste records
  ///
  /// Returns [Either<Failure, List<WasteRecordModel>>]
  /// - When online: fetches from API and updates local DB
  /// - When offline: returns from local DB only
  Future<Either<Failure, List<WasteRecordModel>>> getAllWasteRecords({
    String? status,
    int page = 1,
    int perPage = 20,
  }) async {
    final connected = await isOnline;

    if (connected) {
      // Fetch from API
      try {
        final queryParameters = <String, dynamic>{
          'page': page,
          'per_page': perPage,
          if (status != null) ...{'status': status},
        };
        final response = await apiClient.dio.get(
          '/waste-records',
          queryParameters: queryParameters,
        );

        final apiResponse = WasteRecordListResponse.fromJson(response.data);
        final records = apiResponse.data;

        // Save to local database
        for (final record in records) {
          await _dao.saveWasteRecord(ModelMapper.toDbWasteRecord(record));
        }

        return Either.right(records);
      } catch (e) {
        // Fallback to local database on error
        final localRecords = await _dao.getAllWasteRecords();
        final domainRecords = localRecords.map(ModelMapper.toApiWasteRecord).toList();
        return Either.right(domainRecords);
      }
    } else {
      // Offline: return from local database
      final localRecords = status != null
          ? await _dao.getWasteRecordsByStatus(status)
          : await _dao.getAllWasteRecords();

      final domainRecords = localRecords.map(ModelMapper.toApiWasteRecord).toList();
      return Either.right(domainRecords);
    }
  }

  /// Get waste record by ID
  ///
  /// Returns [Either<Failure, WasteRecordModel>]
  Future<Either<Failure, WasteRecordModel>> getWasteRecordById(String id) async {
    final connected = await isOnline;

    if (connected) {
      try {
        final response = await apiClient.dio.get('/waste-records/$id');
        final record = WasteRecordModel.fromJson(response.data['data']);

        // Save to local database
        await _dao.saveWasteRecord(ModelMapper.toDbWasteRecord(record));

        return Either.right(record);
      } catch (e) {
        // Fallback to local database
        final localRecord = await _dao.getWasteRecordById(id);
        if (localRecord != null) {
          return Either.right(ModelMapper.toApiWasteRecord(localRecord));
        }
        return Either.left(const NotFoundFailure(message: 'Waste record not found'));
      }
    } else {
      // Offline: return from local database
      final localRecord = await _dao.getWasteRecordById(id);
      if (localRecord != null) {
        return Either.right(ModelMapper.toApiWasteRecord(localRecord));
      }
      return Either.left(
        const NoInternetFailure(message: 'Offline and record not found locally'),
      );
    }
  }

  // ===========================================================================
  // CREATE OPERATIONS
  // ===========================================================================

  /// Create a new waste record
  ///
  /// Returns [Either<Failure, WasteRecordModel>]
  /// - When online: creates via API and saves to local DB
  /// - When offline: creates locally with isLocalOnly=true and enqueues for sync
  Future<Either<Failure, WasteRecordModel>> createWasteRecord(
    CreateWasteRecordRequest request, {
    bool saveAsDraft = false,
  }) async {
    final connected = await isOnline;

    if (connected && !saveAsDraft) {
      // Online: create via API
      try {
        final response = await apiClient.dio.post(
          '/waste-records',
          data: request.toJson(),
        );

        final record = WasteRecordModel.fromJson(response.data['data']);

        // Save to local database
        await _dao.saveWasteRecord(ModelMapper.toDbWasteRecord(record));

        return Either.right(record);
      } catch (e) {
        return Either.left(_mapUnknownExceptionToFailure(e));
      }
    } else {
      // Offline or save as draft: create locally and enqueue for sync
      final tempId = 'local_${DateTime.now().millisecondsSinceEpoch}';
      final recordNumber =
          'WR-${DateTime.now().year}-${(await _dao.getAllWasteRecords()).length + 1}';
      final localRecord = ModelMapper.createLocalDraftWasteRecord(
        id: tempId,
        recordNumber: recordNumber,
        date: request.date,
        quantity: request.quantity,
        unit: request.unit,
        source: request.source,
        description: request.description,
        notes: request.notes,
        wasteTypeId: request.wasteTypeId,
        createdBy: 'local-user',
      ).copyWith(
        status: saveAsDraft ? 'draft' : 'submitted',
        submittedBy: Value(saveAsDraft ? null : 'local-user'),
        submittedAt: Value(saveAsDraft ? null : DateTime.now()),
      );

      await _dao.saveWasteRecord(localRecord);

      if (!saveAsDraft) {
        // Enqueue for sync
        await syncQueueService.enqueueCreate(
          entityType: 'waste_record',
          entityId: tempId,
          payload: request.toJson(),
        );
      }

      // Return as domain model
      final domainRecord = ModelMapper.toApiWasteRecord(localRecord);
      return Either.right(domainRecord);
    }
  }

  // ===========================================================================
  // UPDATE OPERATIONS
  // ===========================================================================

  /// Update an existing waste record
  ///
  /// Returns [Either<Failure, WasteRecordModel>]
  /// - When online: updates via API and local DB
  /// - When offline: updates locally with isLocalOnly=true and enqueues for sync
  Future<Either<Failure, WasteRecordModel>> updateWasteRecord(
    String id,
    CreateWasteRecordRequest request,
  ) async {
    final connected = await isOnline;

    if (connected) {
      // Online: update via API
      try {
        final response = await apiClient.dio.put(
          '/waste-records/$id',
          data: request.toJson(),
        );

        final record = WasteRecordModel.fromJson(response.data['data']);

        // Update local database
        await _dao.saveWasteRecord(ModelMapper.toDbWasteRecord(record));

        return Either.right(record);
      } catch (e) {
        return Either.left(_mapUnknownExceptionToFailure(e));
      }
    } else {
      // Offline: update locally and enqueue for sync
      final existingRecord = await _dao.getWasteRecordById(id);
      if (existingRecord == null) {
        return Either.left(const NotFoundFailure(message: 'Waste record not found'));
      }

      final updatedRecord = existingRecord.copyWith(
        date: request.date,
        quantity: request.quantity,
        unit: request.unit,
        source: request.source,
        description: Value(request.description),
        notes: Value(request.notes),
        wasteTypeId: request.wasteTypeId,
        updatedAt: DateTime.now(),
        isSynced: false,
        isLocalOnly: true,
      );

      await _dao.saveWasteRecord(updatedRecord);

      // Enqueue for sync
      await syncQueueService.enqueueUpdate(
        entityType: 'waste_record',
        entityId: id,
        payload: request.toJson(),
      );

      final domainRecord = ModelMapper.toApiWasteRecord(updatedRecord);
      return Either.right(domainRecord);
    }
  }

  // ===========================================================================
  // DELETE OPERATIONS
  // ===========================================================================

  /// Delete a waste record
  ///
  /// Returns [Either<Failure, void>]
  /// - When online: deletes via API and local DB
  /// - When offline: marks as deleted locally and enqueues for sync
  Future<Either<Failure, void>> deleteWasteRecord(String id) async {
    final connected = await isOnline;

    if (connected) {
      // Online: delete via API
      try {
        await apiClient.dio.delete('/waste-records/$id');

        // Delete from local database
        await _dao.deleteWasteRecord(id);

        return Either.right(null);
      } catch (e) {
        return Either.left(_mapUnknownExceptionToFailure(e));
      }
    } else {
      // Offline: mark as deleted and enqueue for sync
      final existingRecord = await _dao.getWasteRecordById(id);
      if (existingRecord == null) {
        return Either.left(const NotFoundFailure(message: 'Waste record not found'));
      }

      await _dao.deleteWasteRecord(id);

      // Enqueue for sync
      await syncQueueService.enqueueDelete(
        entityType: 'waste_record',
        entityId: id,
      );

      return Either.right(null);
    }
  }

  // ===========================================================================
  // ACTION OPERATIONS
  // ===========================================================================

  /// Submit waste record for approval
  ///
  /// Returns [Either<Failure, WasteRecordModel>]
  Future<Either<Failure, WasteRecordModel>> submitWasteRecord(String id) async {
    final connected = await isOnline;

    if (connected) {
      // Online: submit via API
      try {
        final response = await apiClient.dio.post('/waste-records/$id/submit');
        final record = WasteRecordModel.fromJson(response.data['data']);

        // Update local database
        await _dao.saveWasteRecord(ModelMapper.toDbWasteRecord(record));

        return Either.right(record);
      } catch (e) {
        return Either.left(_mapUnknownExceptionToFailure(e));
      }
    } else {
      // Offline: update status locally and enqueue for sync
      final existingRecord = await _dao.getWasteRecordById(id);
      if (existingRecord == null) {
        return Either.left(const NotFoundFailure(message: 'Waste record not found'));
      }

      await _dao.updateWasteRecordStatus(id, 'submitted');

      // Enqueue for sync
      await syncQueueService.enqueueSubmit(
        entityType: 'waste_record',
        entityId: id,
      );

      final updatedRecord = await _dao.getWasteRecordById(id);
      if (updatedRecord != null) {
        return Either.right(ModelMapper.toApiWasteRecord(updatedRecord));
      }
      return Either.left(const UnknownFailure(message: 'Failed to update record'));
    }
  }

  /// Approve waste record
  ///
  /// Returns [Either<Failure, WasteRecordModel>]
  Future<Either<Failure, WasteRecordModel>> approveWasteRecord(String id) async {
    final connected = await isOnline;

    if (connected) {
      // Online: approve via API
      try {
        final response = await apiClient.dio.post('/waste-records/$id/approve');
        final record = WasteRecordModel.fromJson(response.data['data']);

        // Update local database
        await _dao.saveWasteRecord(ModelMapper.toDbWasteRecord(record));

        return Either.right(record);
      } catch (e) {
        return Either.left(_mapUnknownExceptionToFailure(e));
      }
    } else {
      // Offline: update status locally and enqueue for sync
      final existingRecord = await _dao.getWasteRecordById(id);
      if (existingRecord == null) {
        return Either.left(const NotFoundFailure(message: 'Waste record not found'));
      }

      await _dao.updateWasteRecordStatus(id, 'approved');

      // Enqueue for sync (high priority)
      await syncQueueService.enqueueSubmit(
        entityType: 'waste_record',
        entityId: id,
      );

      final updatedRecord = await _dao.getWasteRecordById(id);
      if (updatedRecord != null) {
        return Either.right(ModelMapper.toApiWasteRecord(updatedRecord));
      }
      return Either.left(const UnknownFailure(message: 'Failed to update record'));
    }
  }

  /// Reject waste record
  ///
  /// Returns [Either<Failure, WasteRecordModel>]
  Future<Either<Failure, WasteRecordModel>> rejectWasteRecord(String id) async {
    final connected = await isOnline;

    if (connected) {
      // Online: reject via API
      try {
        final response = await apiClient.dio.post('/waste-records/$id/reject');
        final record = WasteRecordModel.fromJson(response.data['data']);

        // Update local database
        await _dao.saveWasteRecord(ModelMapper.toDbWasteRecord(record));

        return Either.right(record);
      } catch (e) {
        return Either.left(_mapUnknownExceptionToFailure(e));
      }
    } else {
      // Offline: update status locally and enqueue for sync
      final existingRecord = await _dao.getWasteRecordById(id);
      if (existingRecord == null) {
        return Either.left(const NotFoundFailure(message: 'Waste record not found'));
      }

      await _dao.updateWasteRecordStatus(id, 'rejected');

      // Enqueue for sync
      await syncQueueService.enqueueSubmit(
        entityType: 'waste_record',
        entityId: id,
      );

      final updatedRecord = await _dao.getWasteRecordById(id);
      if (updatedRecord != null) {
        return Either.right(ModelMapper.toApiWasteRecord(updatedRecord));
      }
      return Either.left(const UnknownFailure(message: 'Failed to update record'));
    }
  }

  // ===========================================================================
  // UTILITY METHODS
  // ===========================================================================

  /// Get pending sync count
  Future<int> getPendingSyncCount() async {
    return await _dao.getPendingSyncWasteRecords()
        .then((records) => records.length);
  }

  /// Get records by status
  Future<List<WasteRecordModel>> getRecordsByStatus(String status) async {
    final records = await _dao.getWasteRecordsByStatus(status);
    return records.map(ModelMapper.toApiWasteRecord).toList();
  }

  /// Get records created by current user
  Future<List<WasteRecordModel>> getRecordsByUser(String userId) async {
    final records = await _dao.getWasteRecordsByUser(userId);
    return records.map(ModelMapper.toApiWasteRecord).toList();
  }

  Failure _mapUnknownExceptionToFailure(Object e) {
    // Basic error mapping - should be enhanced
    if (e.toString().contains('404')) {
      return const NotFoundFailure(message: 'Resource not found');
    } else if (e.toString().contains('401')) {
      return const UnauthorizedFailure();
    } else if (e.toString().contains('403')) {
      return const ForbiddenFailure();
    } else if (e.toString().contains('422')) {
      return const ValidationFailure(message: 'Validation error');
    } else {
      return UnknownFailure(message: e.toString());
    }
  }
}
