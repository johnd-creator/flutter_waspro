import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../../core/auth/presentation/auth_state.dart';
import '../../../../../../shared/models/waste_record_model.dart';
import '../../../../../../shared/models/transportation_model.dart';

/// Dashboard Stats
class DashboardStats {
  final int totalWasteRecords;
  final int draftRecords;
  final int submittedRecords;
  final int approvedRecords;
  final int rejectedRecords;
  final int pendingApprovals;
  final int totalTransportations;
  final int pendingTransportations;
  final int dispatchedTransportations;
  final int deliveredTransportations;
  final DateTime? lastUpdated;

  const DashboardStats({
    required this.totalWasteRecords,
    required this.draftRecords,
    required this.submittedRecords,
    required this.approvedRecords,
    required this.rejectedRecords,
    required this.pendingApprovals,
    required this.totalTransportations,
    required this.pendingTransportations,
    required this.dispatchedTransportations,
    required this.deliveredTransportations,
    this.lastUpdated,
  });

  DashboardStats copyWith({
    int? totalWasteRecords,
    int? draftRecords,
    int? submittedRecords,
    int? approvedRecords,
    int? rejectedRecords,
    int? pendingApprovals,
    int? totalTransportations,
    int? pendingTransportations,
    int? dispatchedTransportations,
    int? deliveredTransportations,
    DateTime? lastUpdated,
  }) {
    return DashboardStats(
      totalWasteRecords: totalWasteRecords ?? this.totalWasteRecords,
      draftRecords: draftRecords ?? this.draftRecords,
      submittedRecords: submittedRecords ?? this.submittedRecords,
      approvedRecords: approvedRecords ?? this.approvedRecords,
      rejectedRecords: rejectedRecords ?? this.rejectedRecords,
      pendingApprovals: pendingApprovals ?? this.pendingApprovals,
      totalTransportations: totalTransportations ?? this.totalTransportations,
      pendingTransportations: pendingTransportations ?? this.pendingTransportations,
      dispatchedTransportations: dispatchedTransportations ?? this.dispatchedTransportations,
      deliveredTransportations: deliveredTransportations ?? this.deliveredTransportations,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }

  /// Calculate completion percentage
  double get wasteRecordCompletion {
    if (totalWasteRecords == 0) return 0.0;
    return ((draftRecords + submittedRecords + approvedRecords + rejectedRecords) / totalWasteRecords) * 100;
  }

  /// Calculate approval percentage
  double get approvalCompletion {
    if (submittedRecords == 0) return 0.0;
    return ((approvedRecords + rejectedRecords) / submittedRecords) * 100;
  }

  /// Calculate transportation completion
  double get transportationCompletion {
    if (totalTransportations == 0) return 0.0;
    return ((pendingTransportations + dispatchedTransportations + deliveredTransportations) / totalTransportations) * 100;
  }
}

/// Recent Activity Item
class RecentActivity {
  final String id;
  final String type; // 'waste_record', 'transportation', 'approval'
  final String title;
  final String description;
  final DateTime createdAt;
  final String status;
  final Map<String, dynamic>? metadata;

  const RecentActivity({
    required this.id,
    required this.type,
    required this.title,
    required this.description,
    required this.createdAt,
    required this.status,
    this.metadata,
  });

  factory RecentActivity.fromWasteRecord(WasteRecordModel record) {
    return RecentActivity(
      id: record.id,
      type: 'waste_record',
      title: 'Waste Record ${record.recordNumber}',
      description: '${record.quantity} ${record.unit} - ${record.source}',
      createdAt: record.createdAt,
      status: record.status,
      metadata: {
        'waste_type': record.wasteType.name,
        'created_by': record.createdBy.name,
      },
    );
  }

  factory RecentActivity.fromTransportation(TransportationModel transportation) {
    return RecentActivity(
      id: transportation.id,
      type: 'transportation',
      title: 'Transportation ${transportation.transportationNumber}',
      description: '${transportation.quantity} ${transportation.unit} - ${transportation.vendor.name}',
      createdAt: transportation.createdAt,
      status: transportation.status,
      metadata: {
        'waste_record': transportation.wasteRecord.recordNumber,
        'created_by': transportation.createdBy.name,
      },
    );
  }
}

/// Dashboard State
class DashboardState {
  final bool isLoading;
  final bool isRefreshing;
  final DashboardStats? stats;
  final List<RecentActivity> recentActivities;
  final String? errorMessage;

  const DashboardState({
    this.isLoading = false,
    this.isRefreshing = false,
    this.stats,
    this.recentActivities = const [],
    this.errorMessage,
  });

  DashboardState copyWith({
    bool? isLoading,
    bool? isRefreshing,
    DashboardStats? stats,
    List<RecentActivity>? recentActivities,
    String? errorMessage,
  }) {
    return DashboardState(
      isLoading: isLoading ?? this.isLoading,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      stats: stats ?? this.stats,
      recentActivities: recentActivities ?? this.recentActivities,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}

/// Dashboard State Notifier
class DashboardNotifier extends StateNotifier<DashboardState> {
  final AuthState authState;

  DashboardNotifier(this.authState) : super(const DashboardState()) {
    // Load initial data
    loadDashboard();
  }

  /// Load dashboard data
  Future<void> loadDashboard() async {
    state = state.copyWith(isLoading: true);

    try {
      // TODO: Fetch actual data from repositories
      // For now, use mock data

      // Simulate API delay
      await Future.delayed(const Duration(seconds: 1));

      // Create mock stats
      final stats = DashboardStats(
        totalWasteRecords: 45,
        draftRecords: 8,
        submittedRecords: 22,
        approvedRecords: 12,
        rejectedRecords: 3,
        pendingApprovals: 7,
        totalTransportations: 28,
        pendingTransportations: 5,
        dispatchedTransportations: 15,
        deliveredTransportations: 8,
        lastUpdated: DateTime.now(),
      );

      // Create mock recent activities
      final activities = <RecentActivity>[
        RecentActivity(
          id: '1',
          type: 'waste_record',
          title: 'Waste Record WR-2024-001 approved',
          description: '500 kg of Fly Ash from Plant A',
          createdAt: DateTime.now().subtract(const Duration(minutes: 5)),
          status: 'approved',
        ),
        RecentActivity(
          id: '2',
          type: 'transportation',
          title: 'Transportation TR-2024-045 delivered',
          description: '300 kg to Vendor ABC',
          createdAt: DateTime.now().subtract(const Duration(hours: 1)),
          status: 'delivered',
        ),
        RecentActivity(
          id: '3',
          type: 'approval',
          title: 'New approval request',
          description: 'Waste Record WR-2024-046 submitted for approval',
          createdAt: DateTime.now().subtract(const Duration(minutes: 30)),
          status: 'pending',
        ),
      ];

      state = DashboardState(
        isLoading: false,
        stats: stats,
        recentActivities: activities,
      );
    } catch (e) {
      state = DashboardState(
        isLoading: false,
        errorMessage: e.toString(),
      );
    }
  }

  /// Refresh dashboard data (pull-to-refresh)
  Future<void> refresh() async {
    state = state.copyWith(isRefreshing: true);

    try {
      // Reload data
      await loadDashboard();

      state = state.copyWith(isRefreshing: false);
    } catch (e) {
      state = state.copyWith(
        isRefreshing: false,
        errorMessage: e.toString(),
      );
    }
  }

  /// Clear error message
  void clearError() {
    if (state.errorMessage != null) {
      state = state.copyWith(errorMessage: null);
    }
  }
}

/// Dashboard State Provider
final dashboardProvider = StateNotifierProvider<DashboardNotifier, DashboardState>((ref) {
  final authState = ref.watch(authStateProvider);
  return DashboardNotifier(authState);
});

/// Dashboard Stats Provider
final dashboardStatsProvider = Provider<DashboardStats?>((ref) {
  final state = ref.watch(dashboardProvider);
  return state.stats;
});

/// Recent Activities Provider
final recentActivitiesProvider = Provider<List<RecentActivity>>((ref) {
  final state = ref.watch(dashboardProvider);
  return state.recentActivities;
});

/// Is Loading Provider
final isDashboardLoadingProvider = Provider<bool>((ref) {
  final state = ref.watch(dashboardProvider);
  return state.isLoading;
});

/// Is Refreshing Provider
final isDashboardRefreshingProvider = Provider<bool>((ref) {
  final state = ref.watch(dashboardProvider);
  return state.isRefreshing;
});

/// Error Message Provider
final dashboardErrorProvider = Provider<String?>((ref) {
  final state = ref.watch(dashboardProvider);
  return state.errorMessage;
});
