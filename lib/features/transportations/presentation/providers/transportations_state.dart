import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../shared/models/transportation_model.dart';
import '../../domain/transportation_repository.dart';

/// Transportations List State
class TransportationsListState {
  final bool isLoading;
  final bool isRefreshing;
  final List<TransportationModel> transportations;
  final String? errorMessage;
  final String? selectedStatus;
  final int currentPage;
  final int totalPages;
  final bool hasMoreData;

  const TransportationsListState({
    this.isLoading = false,
    this.isRefreshing = false,
    this.transportations = const [],
    this.errorMessage,
    this.selectedStatus,
    this.currentPage = 1,
    this.totalPages = 1,
    this.hasMoreData = false,
  });

  TransportationsListState copyWith({
    bool? isLoading,
    bool? isRefreshing,
    List<TransportationModel>? transportations,
    String? errorMessage,
    String? selectedStatus,
    int? currentPage,
    int? totalPages,
    bool? hasMoreData,
  }) {
    return TransportationsListState(
      isLoading: isLoading ?? this.isLoading,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      transportations: transportations ?? this.transportations,
      errorMessage: errorMessage,
      selectedStatus: selectedStatus ?? this.selectedStatus,
      currentPage: currentPage ?? this.currentPage,
      totalPages: totalPages ?? this.totalPages,
      hasMoreData: hasMoreData ?? this.hasMoreData,
    );
  }
}

/// Transportations List Notifier
class TransportationsListNotifier extends StateNotifier<TransportationsListState> {
  final TransportationRepository repository;

  TransportationsListNotifier(this.repository) : super(const TransportationsListState());

  /// Load transportations
  Future<void> loadTransportations({
    String? status,
    bool refresh = false,
  }) async {
    if (refresh) {
      state = state.copyWith(isRefreshing: true, errorMessage: null);
    } else {
      state = state.copyWith(isLoading: true, errorMessage: null);
    }

    try {
      final result = await repository.getAllTransportations(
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
        (transportations) {
          state = state.copyWith(
            isLoading: false,
            isRefreshing: false,
            transportations: transportations,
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

  /// Load more transportations (pagination)
  Future<void> loadMoreTransportations() async {
    if (state.isLoading || !state.hasMoreData) return;

    final nextPage = state.currentPage + 1;
    final result = await repository.getAllTransportations(
      status: state.selectedStatus,
      page: nextPage,
    );

    result.fold(
      (failure) {
        // Silently fail for pagination
      },
      (transportations) {
        state = state.copyWith(
          transportations: [...state.transportations, ...transportations],
          currentPage: nextPage,
          hasMoreData: nextPage < state.totalPages,
        );
      },
    );
  }

  /// Filter by status
  void filterByStatus(String? status) {
    state = state.copyWith(selectedStatus: status);
    loadTransportations(status: status);
  }

  /// Refresh list
  Future<void> refresh() {
    return loadTransportations(refresh: true);
  }

  /// Clear error
  void clearError() {
    if (state.errorMessage != null) {
      state = state.copyWith(errorMessage: null);
    }
  }
}

/// Transportation Detail State
class TransportationDetailState {
  final bool isLoading;
  final TransportationModel? transportation;
  final String? errorMessage;
  final bool isDeleting;
  final bool isDispatching;
  final bool isDelivering;
  final bool isCancelling;

  const TransportationDetailState({
    this.isLoading = false,
    this.transportation,
    this.errorMessage,
    this.isDeleting = false,
    this.isDispatching = false,
    this.isDelivering = false,
    this.isCancelling = false,
  });

  TransportationDetailState copyWith({
    bool? isLoading,
    TransportationModel? transportation,
    String? errorMessage,
    bool? isDeleting,
    bool? isDispatching,
    bool? isDelivering,
    bool? isCancelling,
  }) {
    return TransportationDetailState(
      isLoading: isLoading ?? this.isLoading,
      transportation: transportation ?? this.transportation,
      errorMessage: errorMessage,
      isDeleting: isDeleting ?? this.isDeleting,
      isDispatching: isDispatching ?? this.isDispatching,
      isDelivering: isDelivering ?? this.isDelivering,
      isCancelling: isCancelling ?? this.isCancelling,
    );
  }
}

/// Transportation Detail Notifier
class TransportationDetailNotifier extends StateNotifier<TransportationDetailState> {
  final TransportationRepository repository;

  TransportationDetailNotifier(this.repository) : super(const TransportationDetailState());

  /// Load transportation details
  Future<void> loadTransportation(String id) async {
    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      final result = await repository.getTransportationById(id);

      result.fold(
        (failure) {
          state = state.copyWith(
            isLoading: false,
            errorMessage: failure.message,
          );
        },
        (transportation) {
          state = state.copyWith(
            isLoading: false,
            transportation: transportation,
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

  /// Dispatch transportation
  Future<bool> dispatchTransportation(String id, String userId) async {
    state = state.copyWith(isDispatching: true, errorMessage: null);

    try {
      final result = await repository.dispatchTransportation(id, userId);

      return result.fold(
        (failure) {
          state = state.copyWith(
            isDispatching: false,
            errorMessage: failure.message,
          );
          return false;
        },
        (updatedTransportation) {
          state = state.copyWith(
            isDispatching: false,
            transportation: updatedTransportation,
            errorMessage: null,
          );
          return true;
        },
      );
    } catch (e) {
      state = state.copyWith(
        isDispatching: false,
        errorMessage: e.toString(),
      );
      return false;
    }
  }

  /// Deliver transportation
  Future<bool> deliverTransportation(String id, String userId) async {
    state = state.copyWith(isDelivering: true, errorMessage: null);

    try {
      final result = await repository.deliverTransportation(id, userId);

      return result.fold(
        (failure) {
          state = state.copyWith(
            isDelivering: false,
            errorMessage: failure.message,
          );
          return false;
        },
        (updatedTransportation) {
          state = state.copyWith(
            isDelivering: false,
            transportation: updatedTransportation,
            errorMessage: null,
          );
          return true;
        },
      );
    } catch (e) {
      state = state.copyWith(
        isDelivering: false,
        errorMessage: e.toString(),
      );
      return false;
    }
  }

  /// Cancel transportation
  Future<bool> cancelTransportation(String id, String? reason) async {
    state = state.copyWith(isCancelling: true, errorMessage: null);

    try {
      final result = await repository.cancelTransportation(id, reason);

      return result.fold(
        (failure) {
          state = state.copyWith(
            isCancelling: false,
            errorMessage: failure.message,
          );
          return false;
        },
        (updatedTransportation) {
          state = state.copyWith(
            isCancelling: false,
            transportation: updatedTransportation,
            errorMessage: null,
          );
          return true;
        },
      );
    } catch (e) {
      state = state.copyWith(
        isCancelling: false,
        errorMessage: e.toString(),
      );
      return false;
    }
  }

  /// Delete transportation
  Future<bool> deleteTransportation(String id) async {
    state = state.copyWith(isDeleting: true, errorMessage: null);

    try {
      final result = await repository.deleteTransportation(id);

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
            transportation: null,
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

/// Transportations List Notifier Provider
final transportationsListNotifierProvider =
    StateNotifierProvider<TransportationsListNotifier, TransportationsListState>((ref) {
  final repository = ref.watch(transportationRepositoryProvider);
  return TransportationsListNotifier(repository);
});

/// Transportation Detail Notifier Provider
final transportationDetailNotifierProvider =
    StateNotifierProvider.family<TransportationDetailNotifier, TransportationDetailState, String>((ref, id) {
  final repository = ref.watch(transportationRepositoryProvider);
  return TransportationDetailNotifier(repository);
});

/// Transportations Provider (list only)
final transportationsProvider = Provider<List<TransportationModel>>((ref) {
  final state = ref.watch(transportationsListNotifierProvider);
  return state.transportations;
});

/// Transportation Provider (single)
final transportationProvider = Provider.family<TransportationModel?, String>((ref, id) {
  final state = ref.watch(transportationDetailNotifierProvider(id));
  return state.transportation;
});

/// Is Loading Provider (list)
final isTransportationsLoadingProvider = Provider<bool>((ref) {
  final state = ref.watch(transportationsListNotifierProvider);
  return state.isLoading;
});

/// Is Loading Provider (detail)
final isTransportationLoadingProvider = Provider.family<bool, String>((ref, id) {
  final state = ref.watch(transportationDetailNotifierProvider(id));
  return state.isLoading;
});

/// Error Message Provider (list)
final transportationsErrorProvider = Provider<String?>((ref) {
  final state = ref.watch(transportationsListNotifierProvider);
  return state.errorMessage;
});

/// Error Message Provider (detail)
final transportationErrorProvider = Provider.family<String?, String>((ref, id) {
  final state = ref.watch(transportationDetailNotifierProvider(id));
  return state.errorMessage;
});
