import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/base_repository.dart';
import '../../../../core/network/network_info.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/storage/dao/transportation_dao.dart';
import '../../../../core/storage/local_database.dart';
import '../../../../shared/models/transportation_model.dart';
import '../../../../shared/services/mappers/model_mapper.dart';
import '../../../../core/error/failures.dart';
import '../../sync/services/sync_queue_service.dart';

/// Transportations Repository
///
/// Handles all transportation operations with offline-first support
/// - Fetches from API when online
/// - Falls back to local database when offline
/// - Queues write operations for sync
/// - Integrates with sync engine
final transportationRepositoryProvider = Provider<TransportationRepository>((ref) {
  final db = ref.watch(databaseProvider);
  final networkInfo = ref.watch(networkInfoProvider);
  final apiClient = ref.watch(apiClientProvider);
  final syncQueueService = ref.watch(syncQueueServiceProvider);

  return TransportationRepository._(
    db: db,
    networkInfo: networkInfo,
    apiClient: apiClient,
    syncQueueService: syncQueueService,
  );
});

class TransportationRepository extends BaseRepository {
  final AppDatabase db;
  final SyncQueueService syncQueueService;

  TransportationRepository._({
    required this.db,
    required super.networkInfo,
    required super.apiClient,
    required this.syncQueueService,
  });

  TransportationDao get _dao => db.transportationDao;

  // ===========================================================================
  // FETCH OPERATIONS
  // ===========================================================================

  /// Get all transportations
  ///
  /// Returns [Either<Failure, List<TransportationModel>>]
  /// - When online: fetches from API and updates local DB
  /// - When offline: returns from local DB only
  Future<Either<Failure, List<TransportationModel>>> getAllTransportations({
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
          '/transportations',
          queryParameters: queryParameters,
        );

        final apiResponse = TransportationListResponse.fromJson(response.data);
        final transportations = apiResponse.data;

        // Save to local database
        for (final transportation in transportations) {
          await _dao.saveTransportation(ModelMapper.toDbTransportation(transportation));
        }

        return Either.right(transportations);
      } catch (e) {
        // Fallback to local database on error
        final localTransportations = await _dao.getAllTransportations();
        final domainTransportations = localTransportations.map(ModelMapper.toApiTransportation).toList();
        return Either.right(domainTransportations);
      }
    } else {
      // Offline: return from local database
      final localTransportations = status != null
          ? await _dao.getTransportationsByStatus(status)
          : await _dao.getAllTransportations();

      final domainTransportations = localTransportations.map(ModelMapper.toApiTransportation).toList();
      return Either.right(domainTransportations);
    }
  }

  /// Get transportation by ID
  ///
  /// Returns [Either<Failure, TransportationModel>]
  Future<Either<Failure, TransportationModel>> getTransportationById(String id) async {
    final connected = await isOnline;

    if (connected) {
      try {
        final response = await apiClient.dio.get('/transportations/$id');
        final transportation = TransportationModel.fromJson(response.data['data']);

        // Save to local database
        await _dao.saveTransportation(ModelMapper.toDbTransportation(transportation));

        return Either.right(transportation);
      } catch (e) {
        // Fallback to local database
        final localTransportation = await _dao.getTransportationById(id);
        if (localTransportation != null) {
          return Either.right(ModelMapper.toApiTransportation(localTransportation));
        }
        return Either.left(const NotFoundFailure(message: 'Transportation not found'));
      }
    } else {
      // Offline: return from local database
      final localTransportation = await _dao.getTransportationById(id);
      if (localTransportation != null) {
        return Either.right(ModelMapper.toApiTransportation(localTransportation));
      }
      return Either.left(
        const NoInternetFailure(message: 'Offline and transportation not found locally'),
      );
    }
  }

  // ===========================================================================
  // CREATE OPERATIONS
  // ===========================================================================

  /// Create a new transportation
  ///
  /// Returns [Either<Failure, TransportationModel>]
  /// - When online: creates via API and saves to local DB
  /// - When offline: creates locally with isLocalOnly=true and enqueues for sync
  Future<Either<Failure, TransportationModel>> createTransportation(
    CreateTransportationRequest request,
  ) async {
    final connected = await isOnline;

    if (connected) {
      // Online: create via API
      try {
        final response = await apiClient.dio.post(
          '/transportations',
          data: request.toJson(),
        );

        final transportation = TransportationModel.fromJson(response.data['data']);

        // Save to local database
        await _dao.saveTransportation(ModelMapper.toDbTransportation(transportation));

        return Either.right(transportation);
      } catch (e) {
        return Either.left(_mapUnknownExceptionToFailure(e));
      }
    } else {
      // Offline: create locally and enqueue for sync
      final tempId = 'local_${DateTime.now().millisecondsSinceEpoch}';
      final transportationNumber =
          'TR-${DateTime.now().year}-${(await _dao.getAllTransportations()).length + 1}';
      final localTransportation = ModelMapper.createLocalDraftTransportation(
        id: tempId,
        transportationNumber: transportationNumber,
        date: request.date,
        quantity: request.quantity,
        unit: request.unit,
        wasteRecordId: request.wasteRecordId,
        vendorId: request.vendorId,
        createdBy: 'local-user',
      );

      await _dao.saveTransportation(localTransportation);

      // Enqueue for sync
      await syncQueueService.enqueueCreate(
        entityType: 'transportation',
        entityId: tempId,
        payload: request.toJson(),
      );

      // Return as domain model
      final domainTransportation = ModelMapper.toApiTransportation(localTransportation);
      return Either.right(domainTransportation);
    }
  }

  // ===========================================================================
  // UPDATE OPERATIONS
  // ===========================================================================

  /// Update an existing transportation
  ///
  /// Returns [Either<Failure, TransportationModel>]
  /// - When online: updates via API and local DB
  /// - When offline: updates locally with isLocalOnly=true and enqueues for sync
  Future<Either<Failure, TransportationModel>> updateTransportation(
    String id,
    UpdateTransportationRequest request,
  ) async {
    final connected = await isOnline;

    if (connected) {
      // Online: update via API
      try {
        final response = await apiClient.dio.put(
          '/transportations/$id',
          data: request.toJson(),
        );

        final transportation = TransportationModel.fromJson(response.data['data']);

        // Update local database
        await _dao.saveTransportation(ModelMapper.toDbTransportation(transportation));

        return Either.right(transportation);
      } catch (e) {
        return Either.left(_mapUnknownExceptionToFailure(e));
      }
    } else {
      // Offline: update locally and enqueue for sync
      final existingTransportation = await _dao.getTransportationById(id);
      if (existingTransportation == null) {
        return Either.left(const NotFoundFailure(message: 'Transportation not found'));
      }

      final updatedTransportation = existingTransportation.copyWith(
        date: request.date ?? existingTransportation.date,
        quantity: request.quantity ?? existingTransportation.quantity,
        unit: request.unit ?? existingTransportation.unit,
        wasteRecordId: request.wasteRecordId ?? existingTransportation.wasteRecordId,
        vendorId: request.vendorId ?? existingTransportation.vendorId,
        updatedAt: DateTime.now(),
        isSynced: false,
        isLocalOnly: true,
      );

      await _dao.saveTransportation(updatedTransportation);

      // Enqueue for sync
      await syncQueueService.enqueueUpdate(
        entityType: 'transportation',
        entityId: id,
        payload: request.toJson(),
      );

      final domainTransportation = ModelMapper.toApiTransportation(updatedTransportation);
      return Either.right(domainTransportation);
    }
  }

  // ===========================================================================
  // DELETE OPERATIONS
  // ===========================================================================

  /// Delete a transportation
  ///
  /// Returns [Either<Failure, void>]
  /// - When online: deletes via API and local DB
  /// - When offline: marks as deleted locally and enqueues for sync
  Future<Either<Failure, void>> deleteTransportation(String id) async {
    final connected = await isOnline;

    if (connected) {
      // Online: delete via API
      try {
        await apiClient.dio.delete('/transportations/$id');

        // Delete from local database
        await _dao.deleteTransportation(id);

        return Either.right(null);
      } catch (e) {
        return Either.left(_mapUnknownExceptionToFailure(e));
      }
    } else {
      // Offline: mark as deleted and enqueue for sync
      final existingTransportation = await _dao.getTransportationById(id);
      if (existingTransportation == null) {
        return Either.left(const NotFoundFailure(message: 'Transportation not found'));
      }

      await _dao.deleteTransportation(id);

      // Enqueue for sync
      await syncQueueService.enqueueDelete(
        entityType: 'transportation',
        entityId: id,
      );

      return Either.right(null);
    }
  }

  // ===========================================================================
  // ACTION OPERATIONS
  // ===========================================================================

  /// Dispatch transportation
  ///
  /// Returns [Either<Failure, TransportationModel>]
  Future<Either<Failure, TransportationModel>> dispatchTransportation(
    String id,
    String userId,
  ) async {
    final connected = await isOnline;

    if (connected) {
      // Online: dispatch via API
      try {
        final response = await apiClient.dio.post('/transportations/$id/dispatch');
        final transportation = TransportationModel.fromJson(response.data['data']);

        // Update local database
        await _dao.saveTransportation(ModelMapper.toDbTransportation(transportation));

        return Either.right(transportation);
      } catch (e) {
        return Either.left(_mapUnknownExceptionToFailure(e));
      }
    } else {
      // Offline: update status locally and enqueue for sync
      final existingTransportation = await _dao.getTransportationById(id);
      if (existingTransportation == null) {
        return Either.left(const NotFoundFailure(message: 'Transportation not found'));
      }

      await _dao.updateTransportationStatus(id, 'dispatched', userId: userId);

      // Enqueue for sync (high priority)
      await syncQueueService.enqueueSubmit(
        entityType: 'transportation',
        entityId: id,
      );

      final updatedTransportation = await _dao.getTransportationById(id);
      if (updatedTransportation != null) {
        return Either.right(ModelMapper.toApiTransportation(updatedTransportation));
      }
      return Either.left(const UnknownFailure(message: 'Failed to update transportation'));
    }
  }

  /// Deliver transportation
  ///
  /// Returns [Either<Failure, TransportationModel>]
  Future<Either<Failure, TransportationModel>> deliverTransportation(
    String id,
    String userId,
  ) async {
    final connected = await isOnline;

    if (connected) {
      // Online: deliver via API
      try {
        final response = await apiClient.dio.post('/transportations/$id/deliver');
        final transportation = TransportationModel.fromJson(response.data['data']);

        // Update local database
        await _dao.saveTransportation(ModelMapper.toDbTransportation(transportation));

        return Either.right(transportation);
      } catch (e) {
        return Either.left(_mapUnknownExceptionToFailure(e));
      }
    } else {
      // Offline: update status locally and enqueue for sync
      final existingTransportation = await _dao.getTransportationById(id);
      if (existingTransportation == null) {
        return Either.left(const NotFoundFailure(message: 'Transportation not found'));
      }

      await _dao.updateTransportationStatus(id, 'delivered', userId: userId);

      // Enqueue for sync (high priority)
      await syncQueueService.enqueueSubmit(
        entityType: 'transportation',
        entityId: id,
      );

      final updatedTransportation = await _dao.getTransportationById(id);
      if (updatedTransportation != null) {
        return Either.right(ModelMapper.toApiTransportation(updatedTransportation));
      }
      return Either.left(const UnknownFailure(message: 'Failed to update transportation'));
    }
  }

  /// Cancel transportation
  ///
  /// Returns [Either<Failure, TransportationModel>]
  Future<Either<Failure, TransportationModel>> cancelTransportation(
    String id,
    String? reason,
  ) async {
    final connected = await isOnline;

    if (connected) {
      // Online: cancel via API
      try {
        final response = await apiClient.dio.post(
          '/transportations/$id/cancel',
          data: {'reason': reason},
        );
        final transportation = TransportationModel.fromJson(response.data['data']);

        // Update local database
        await _dao.saveTransportation(ModelMapper.toDbTransportation(transportation));

        return Either.right(transportation);
      } catch (e) {
        return Either.left(_mapUnknownExceptionToFailure(e));
      }
    } else {
      // Offline: update status locally and enqueue for sync
      final existingTransportation = await _dao.getTransportationById(id);
      if (existingTransportation == null) {
        return Either.left(const NotFoundFailure(message: 'Transportation not found'));
      }

      await _dao.updateTransportationStatus(id, 'cancelled');

      // Enqueue for sync
      await syncQueueService.enqueueSubmit(
        entityType: 'transportation',
        entityId: id,
      );

      final updatedTransportation = await _dao.getTransportationById(id);
      if (updatedTransportation != null) {
        return Either.right(ModelMapper.toApiTransportation(updatedTransportation));
      }
      return Either.left(const UnknownFailure(message: 'Failed to update transportation'));
    }
  }

  // ===========================================================================
  // UTILITY METHODS
  // ===========================================================================

  /// Get pending sync count
  Future<int> getPendingSyncCount() async {
    return await _dao.getPendingSyncTransportations()
        .then((transportations) => transportations.length);
  }

  /// Get transportations by status
  Future<List<TransportationModel>> getTransportationsByStatus(String status) async {
    final transportations = await _dao.getTransportationsByStatus(status);
    return transportations.map(ModelMapper.toApiTransportation).toList();
  }

  /// Get transportations created by current user
  Future<List<TransportationModel>> getTransportationsByUser(String userId) async {
    final transportations = await _dao.getTransportationsByUser(userId);
    return transportations.map(ModelMapper.toApiTransportation).toList();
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
