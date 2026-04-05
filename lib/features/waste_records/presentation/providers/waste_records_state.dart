import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../shared/models/waste_record_model.dart';
import '../../domain/waste_record_repository.dart';

/// Waste Records List State
class WasteRecordsListState {
  final bool isLoading;
  final bool isRefreshing;
  final List<WasteRecordModel> records;
  final String? errorMessage;
  final String? selectedStatus;
  final int currentPage;
  final int totalPages;
  final bool hasMoreData;

  const WasteRecordsListState({
    this.isLoading = false,
    this.isRefreshing = false,
    this.records = const [],
    this.errorMessage,
    this.selectedStatus,
    this.currentPage = 1,
    this.totalPages = 1,
    this.hasMoreData = false,
  });

  WasteRecordsListState copyWith({
    bool? isLoading,
    bool? isRefreshing,
    List<WasteRecordModel>? records,
    String? errorMessage,
    String? selectedStatus,
    int? currentPage,
    int? totalPages,
    bool? hasMoreData,
  }) {
    return WasteRecordsListState(
      isLoading: isLoading ?? this.isLoading,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      records: records ?? this.records,
      errorMessage: errorMessage,
      selectedStatus: selectedStatus ?? this.selectedStatus,
      currentPage: currentPage ?? this.currentPage,
      totalPages: totalPages ?? this.totalPages,
      hasMoreData: hasMoreData ?? this.hasMoreData,
    );
  }
}

/// Waste Records List Notifier
class WasteRecordsListNotifier extends StateNotifier<WasteRecordsListState> {
  final WasteRecordRepository repository;

  WasteRecordsListNotifier(this.repository) : super(const WasteRecordsListState());

  /// Load waste records
  Future<void> loadWasteRecords({
    String? status,
    bool refresh = false,
  }) async {
    if (refresh) {
      state = state.copyWith(isRefreshing: true, errorMessage: null);
    } else {
      state = state.copyWith(isLoading: true, errorMessage: null);
    }

    try {
      final result = await repository.getAllWasteRecords(
        status: status ?? state.selectedStatus,
        page: refresh ? 1 : state.currentPage,
      );

      result.fold(
        (failure) {
          state = state.copyWith(
            isLoading: false,
            isRefreshing: false,
            errorMessage: failure.message,
          );
        },
        (records) {
          state = state.copyWith(
            isLoading: false,
            isRefreshing: false,
            records: records,
            currentPage: 1,
            totalPages: 1, // TODO: Parse from API response
            hasMoreData: false, // TODO: Parse from API response
            errorMessage: null,
          );
        },
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        isRefreshing: false,
        errorMessage: e.toString(),
      );
    }
  }

  /// Load more records (pagination)
  Future<void> loadMoreRecords() async {
    if (state.isLoading || !state.hasMoreData) return;

    final nextPage = state.currentPage + 1;
    final result = await repository.getAllWasteRecords(
      status: state.selectedStatus,
      page: nextPage,
    );

    result.fold(
      (failure) {
        // Silently fail for pagination
      },
      (records) {
        state = state.copyWith(
          records: [...state.records, ...records],
          currentPage: nextPage,
          hasMoreData: nextPage < state.totalPages,
        );
      },
    );
  }

  /// Filter by status
  void filterByStatus(String? status) {
    state = state.copyWith(selectedStatus: status);
    loadWasteRecords(status: status);
  }

  /// Refresh list
  Future<void> refresh() {
    return loadWasteRecords(refresh: true);
  }

  /// Clear error
  void clearError() {
    if (state.errorMessage != null) {
      state = state.copyWith(errorMessage: null);
    }
  }
}

/// Waste Records Detail State
class WasteRecordDetailState {
  final bool isLoading;
  final WasteRecordModel? record;
  final String? errorMessage;
  final bool isDeleting;
  final bool isSubmitting;
  final bool isApproving;
  final bool isRejecting;

  const WasteRecordDetailState({
    this.isLoading = false,
    this.record,
    this.errorMessage,
    this.isDeleting = false,
    this.isSubmitting = false,
    this.isApproving = false,
    this.isRejecting = false,
  });

  WasteRecordDetailState copyWith({
    bool? isLoading,
    WasteRecordModel? record,
    String? errorMessage,
    bool? isDeleting,
    bool? isSubmitting,
    bool? isApproving,
    bool? isRejecting,
  }) {
    return WasteRecordDetailState(
      isLoading: isLoading ?? this.isLoading,
      record: record ?? this.record,
      errorMessage: errorMessage,
      isDeleting: isDeleting ?? this.isDeleting,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      isApproving: isApproving ?? this.isApproving,
      isRejecting: isRejecting ?? this.isRejecting,
    );
  }
}

/// Waste Records Detail Notifier
class WasteRecordDetailNotifier extends StateNotifier<WasteRecordDetailState> {
  final WasteRecordRepository repository;

  WasteRecordDetailNotifier(this.repository) : super(const WasteRecordDetailState());

  /// Load waste record details
  Future<void> loadWasteRecord(String id) async {
    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      final result = await repository.getWasteRecordById(id);

      result.fold(
        (failure) {
          state = state.copyWith(
            isLoading: false,
            errorMessage: failure.message,
          );
        },
        (record) {
          state = state.copyWith(
            isLoading: false,
            record: record,
            errorMessage: null,
          );
        },
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      );
    }
  }

  /// Submit waste record
  Future<bool> submitWasteRecord(String id) async {
    state = state.copyWith(isSubmitting: true, errorMessage: null);

    try {
      final result = await repository.submitWasteRecord(id);

      return result.fold(
        (failure) {
          state = state.copyWith(
            isSubmitting: false,
            errorMessage: failure.message,
          );
          return false;
        },
        (updatedRecord) {
          state = state.copyWith(
            isSubmitting: false,
            record: updatedRecord,
            errorMessage: null,
          );
          return true;
        },
      );
    } catch (e) {
      state = state.copyWith(
        isSubmitting: false,
        errorMessage: e.toString(),
      );
      return false;
    }
  }

  /// Approve waste record
  Future<bool> approveWasteRecord(String id) async {
    state = state.copyWith(isApproving: true, errorMessage: null);

    try {
      final result = await repository.approveWasteRecord(id);

      return result.fold(
        (failure) {
          state = state.copyWith(
            isApproving: false,
            errorMessage: failure.message,
          );
          return false;
        },
        (updatedRecord) {
          state = state.copyWith(
            isApproving: false,
            record: updatedRecord,
            errorMessage: null,
          );
          return true;
        },
      );
    } catch (e) {
      state = state.copyWith(
        isApproving: false,
        errorMessage: e.toString(),
      );
      return false;
    }
  }

  /// Reject waste record
  Future<bool> rejectWasteRecord(String id) async {
    state = state.copyWith(isRejecting: true, errorMessage: null);

    try {
      final result = await repository.rejectWasteRecord(id);

      return result.fold(
        (failure) {
          state = state.copyWith(
            isRejecting: false,
            errorMessage: failure.message,
          );
          return false;
        },
        (updatedRecord) {
          state = state.copyWith(
            isRejecting: false,
            record: updatedRecord,
            errorMessage: null,
          );
          return true;
        },
      );
    } catch (e) {
      state = state.copyWith(
        isRejecting: false,
        errorMessage: e.toString(),
      );
      return false;
    }
  }

  /// Delete waste record
  Future<bool> deleteWasteRecord(String id) async {
    state = state.copyWith(isDeleting: true, errorMessage: null);

    try {
      final result = await repository.deleteWasteRecord(id);

      return result.fold(
        (failure) {
          state = state.copyWith(
            isDeleting: false,
            errorMessage: failure.message,
          );
          return false;
        },
        (_) {
          state = state.copyWith(
            isDeleting: false,
            record: null,
            errorMessage: null,
          );
          return true;
        },
      );
    } catch (e) {
      state = state.copyWith(
        isDeleting: false,
        errorMessage: e.toString(),
      );
      return false;
    }
  }

  /// Clear error
  void clearError() {
    if (state.errorMessage != null) {
      state = state.copyWith(errorMessage: null);
    }
  }
}

// ============================================================================
// PROVIDERS
// ============================================================================

/// Waste Records List Notifier Provider
final wasteRecordsListNotifierProvider =
    StateNotifierProvider<WasteRecordsListNotifier, WasteRecordsListState>((ref) {
  final repository = ref.watch(wasteRecordRepositoryProvider);
  return WasteRecordsListNotifier(repository);
});

/// Waste Records Detail Notifier Provider
final wasteRecordDetailNotifierProvider =
    StateNotifierProvider.family<WasteRecordDetailNotifier, WasteRecordDetailState, String>((ref, id) {
  final repository = ref.watch(wasteRecordRepositoryProvider);
  return WasteRecordDetailNotifier(repository);
});

/// Waste Records Provider (list only)
final wasteRecordsProvider = Provider<List<WasteRecordModel>>((ref) {
  final state = ref.watch(wasteRecordsListNotifierProvider);
  return state.records;
});

/// Waste Record Provider (single)
final wasteRecordProvider = Provider.family<WasteRecordModel?, String>((ref, id) {
  final state = ref.watch(wasteRecordDetailNotifierProvider(id));
  return state.record;
});

/// Is Loading Provider (list)
final isWasteRecordsLoadingProvider = Provider<bool>((ref) {
  final state = ref.watch(wasteRecordsListNotifierProvider);
  return state.isLoading;
});

/// Is Loading Provider (detail)
final isWasteRecordLoadingProvider = Provider.family<bool, String>((ref, id) {
  final state = ref.watch(wasteRecordDetailNotifierProvider(id));
  return state.isLoading;
});

/// Error Message Provider (list)
final wasteRecordsErrorProvider = Provider<String?>((ref) {
  final state = ref.watch(wasteRecordsListNotifierProvider);
  return state.errorMessage;
});

/// Error Message Provider (detail)
final wasteRecordErrorProvider = Provider.family<String?, String>((ref, id) {
  final state = ref.watch(wasteRecordDetailNotifierProvider(id));
  return state.errorMessage;
});
