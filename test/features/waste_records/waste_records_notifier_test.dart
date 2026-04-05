import 'package:flutter_test/flutter_test.dart';

import 'package:waspro_m/core/error/failures.dart';
import 'package:waspro_m/core/network/base_repository.dart';
import 'package:waspro_m/features/waste_records/domain/waste_record_repository.dart';
import 'package:waspro_m/features/waste_records/presentation/providers/waste_records_state.dart';
import 'package:waspro_m/shared/models/auth_model.dart';
import 'package:waspro_m/shared/models/waste_record_model.dart';

class _FakeWasteRecordRepository implements WasteRecordRepository {
  Either<Failure, List<WasteRecordModel>> listResult;
  Either<Failure, WasteRecordModel> detailResult;
  Either<Failure, WasteRecordModel> submitResult;

  _FakeWasteRecordRepository({
    required this.listResult,
    required this.detailResult,
    required this.submitResult,
  });

  @override
  Future<Either<Failure, List<WasteRecordModel>>> getAllWasteRecords({
    String? status,
    int page = 1,
    int perPage = 20,
  }) async =>
      listResult;

  @override
  Future<Either<Failure, WasteRecordModel>> getWasteRecordById(String id) async => detailResult;

  @override
  Future<Either<Failure, WasteRecordModel>> submitWasteRecord(String id) async => submitResult;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

WasteRecordModel _record({
  String id = 'wr-1',
  String status = 'draft',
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

  return WasteRecordModel(
    id: id,
    recordNumber: 'WR-2026-001',
    date: DateTime(2026, 4, 4),
    status: status,
    quantity: 100,
    unit: 'kg',
    source: 'Plant A',
    description: 'Sample record',
    notes: null,
    wasteType: wasteType,
    createdBy: user,
    submittedBy: null,
    approvedBy: null,
    submittedAt: null,
    approvedAt: null,
    createdAt: DateTime(2026, 4, 4),
    updatedAt: DateTime(2026, 4, 4),
    allowedActions: const ['update', 'submit'],
  );
}

void main() {
  group('WasteRecordsListNotifier', () {
    test('loadWasteRecords stores fetched records on success', () async {
      final notifier = WasteRecordsListNotifier(
        _FakeWasteRecordRepository(
          listResult: Either.right([_record()]),
          detailResult: Either.right(_record()),
          submitResult: Either.right(_record(status: 'submitted')),
        ),
      );

      await notifier.loadWasteRecords();

      expect(notifier.state.records, hasLength(1));
      expect(notifier.state.errorMessage, isNull);
      expect(notifier.state.isLoading, isFalse);
    });

    test('loadWasteRecords exposes failure message on error', () async {
      final notifier = WasteRecordsListNotifier(
        _FakeWasteRecordRepository(
          listResult: Either.left(
            const ServerFailure(message: 'Failed to load records', statusCode: 500),
          ),
          detailResult: Either.right(_record()),
          submitResult: Either.right(_record(status: 'submitted')),
        ),
      );

      await notifier.loadWasteRecords();

      expect(notifier.state.records, isEmpty);
      expect(notifier.state.errorMessage, 'Failed to load records');
    });
  });

  group('WasteRecordDetailNotifier', () {
    test('submitWasteRecord updates state with submitted record', () async {
      final notifier = WasteRecordDetailNotifier(
        _FakeWasteRecordRepository(
          listResult: Either.right([_record()]),
          detailResult: Either.right(_record()),
          submitResult: Either.right(_record(status: 'submitted')),
        ),
      );

      final result = await notifier.submitWasteRecord('wr-1');

      expect(result, isTrue);
      expect(notifier.state.record?.status, 'submitted');
      expect(notifier.state.errorMessage, isNull);
    });
  });
}
