import 'package:flutter_test/flutter_test.dart';

import 'package:waspro_m/core/error/failures.dart';
import 'package:waspro_m/core/network/base_repository.dart';
import 'package:waspro_m/features/transportations/domain/transportation_repository.dart';
import 'package:waspro_m/features/transportations/presentation/providers/transportations_state.dart';
import 'package:waspro_m/shared/models/auth_model.dart';
import 'package:waspro_m/shared/models/transportation_model.dart';

class _FakeTransportationRepository implements TransportationRepository {
  Either<Failure, List<TransportationModel>> listResult;
  Either<Failure, TransportationModel> detailResult;
  Either<Failure, TransportationModel> dispatchResult;

  _FakeTransportationRepository({
    required this.listResult,
    required this.detailResult,
    required this.dispatchResult,
  });

  @override
  Future<Either<Failure, List<TransportationModel>>> getAllTransportations({
    String? status,
    int page = 1,
    int perPage = 20,
  }) async =>
      listResult;

  @override
  Future<Either<Failure, TransportationModel>> getTransportationById(String id) async =>
      detailResult;

  @override
  Future<Either<Failure, TransportationModel>> dispatchTransportation(
    String id,
    String userId,
  ) async =>
      dispatchResult;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

TransportationModel _transportation({
  String id = 'tr-1',
  String status = 'pending',
}) {
  const wasteType = WasteType(
    id: 'wt-1',
    name: 'Fly Ash',
    code: 'FA',
  );
  const user = User(
    id: 'user-1',
    name: 'Jane Doe',
    email: 'jane@example.com',
  );
  const vendor = Vendor(
    id: 'vendor-1',
    name: 'Vendor ABC',
    code: 'VABC',
  );

  return TransportationModel(
    id: id,
    transportationNumber: 'TR-2026-001',
    date: DateTime(2026, 4, 4),
    status: status,
    quantity: 100,
    unit: 'kg',
    wasteRecord: WasteRecordForTransportation(
      id: 'wr-1',
      recordNumber: 'WR-2026-001',
      date: DateTime(2026, 4, 4),
      quantity: 200,
      unit: 'kg',
      source: 'Plant A',
      wasteType: wasteType,
      remainingQuantity: 100,
    ),
    vendor: vendor,
    createdBy: user,
    dispatchedBy: null,
    deliveredBy: null,
    dispatchedAt: null,
    deliveredAt: null,
    cancelledAt: null,
    createdAt: DateTime(2026, 4, 4),
    updatedAt: DateTime(2026, 4, 4),
    allowedActions: const ['dispatch'],
  );
}

void main() {
  group('TransportationsListNotifier', () {
    test('loadTransportations stores fetched transportations on success', () async {
      final notifier = TransportationsListNotifier(
        _FakeTransportationRepository(
          listResult: Either.right([_transportation()]),
          detailResult: Either.right(_transportation()),
          dispatchResult: Either.right(_transportation(status: 'dispatched')),
        ),
      );

      await notifier.loadTransportations();

      expect(notifier.state.transportations, hasLength(1));
      expect(notifier.state.errorMessage, isNull);
      expect(notifier.state.isLoading, isFalse);
    });

    test('loadTransportations exposes failure message on error', () async {
      final notifier = TransportationsListNotifier(
        _FakeTransportationRepository(
          listResult: Either.left(
            const ServerFailure(message: 'Failed to load transportations', statusCode: 500),
          ),
          detailResult: Either.right(_transportation()),
          dispatchResult: Either.right(_transportation(status: 'dispatched')),
        ),
      );

      await notifier.loadTransportations();

      expect(notifier.state.transportations, isEmpty);
      expect(notifier.state.errorMessage, 'Failed to load transportations');
    });
  });

  group('TransportationDetailNotifier', () {
    test('dispatchTransportation updates state with dispatched transportation', () async {
      final notifier = TransportationDetailNotifier(
        _FakeTransportationRepository(
          listResult: Either.right([_transportation()]),
          detailResult: Either.right(_transportation()),
          dispatchResult: Either.right(_transportation(status: 'dispatched')),
        ),
      );

      final result = await notifier.dispatchTransportation('tr-1', 'user-1');

      expect(result, isTrue);
      expect(notifier.state.transportation?.status, 'dispatched');
      expect(notifier.state.errorMessage, isNull);
    });
  });
}
