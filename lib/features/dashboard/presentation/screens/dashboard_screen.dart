import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../../core/auth/presentation/auth_state.dart';
import '../../../../../../core/config/theme_config.dart';
import '../../../../../../shared/models/auth_model.dart';
import '../../../sync/providers/sync_provider.dart';
import '../providers/dashboard_state.dart';
import '../widgets/dashboard_widgets.dart';

/// Dashboard Screen
///
/// Main dashboard showing:
/// - User welcome section
/// - Statistics cards
/// - Progress indicators
/// - Quick actions
/// - Recent activities
/// - Sync status
class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    // Load dashboard data
    Future.microtask(() => ref.read(dashboardProvider.notifier).loadDashboard());
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authStateProvider);
    final dashboardState = ref.watch(dashboardProvider);
    final syncState = ref.watch(syncStateNotifierProvider);
    final user = authState.user;
    final organization = authState.organization;
    final role = authState.role;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          // Sync Status Indicator
          if (syncState.pendingCount > 0)
            Padding(
              padding: EdgeInsets.only(right: 16.w),
              child: Badge(
                label: Text('${syncState.pendingCount}'),
                child: const Icon(Icons.sync),
              ),
            ),
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () => _showProfileBottomSheet(),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => _showLogoutDialog(),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => _handleRefresh(),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.all(16.w),
          child: dashboardState.isLoading
              ? _buildLoading()
              : dashboardState.errorMessage != null
                  ? _buildError(dashboardState.errorMessage!)
                  : _buildDashboard(
                      user,
                      organization,
                      role,
                      dashboardState,
                      syncState,
                    ),
        ),
      ),
    );
  }

  Widget _buildLoading() {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  Widget _buildError(String error) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64.sp,
              color: ThemeConfig.errorColor,
            ),
            SizedBox(height: 16.h),
            Text(
              'Error loading dashboard',
              style: ThemeConfig.headline4,
            ),
            SizedBox(height: 8.h),
            Text(
              error,
              style: ThemeConfig.bodyMedium,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 24.h),
            ElevatedButton(
              onPressed: () {
                ref.read(dashboardProvider.notifier).loadDashboard();
              },
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDashboard(
    User? user,
    Organization? organization,
    Role? role,
    DashboardState dashboardState,
    SyncUIState syncState,
  ) {
    final stats = dashboardState.stats!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Welcome Section
        _buildWelcomeSection(user, organization, role),
        SizedBox(height: 24.h),

        // Sync Status Banner (if offline or pending sync)
        if (!syncState.isConnected || syncState.pendingCount > 0)
          _buildSyncStatusBanner(syncState),
        if (!syncState.isConnected || syncState.pendingCount > 0)
          SizedBox(height: 16.h),

        // Statistics Overview
        _buildStatisticsSection(stats),
        SizedBox(height: 24.h),

        // Progress Indicators
        _buildProgressSection(stats),
        SizedBox(height: 24.h),

        // Quick Actions
        _buildQuickActions(),
        SizedBox(height: 24.h),

        // Recent Activities
        _buildRecentActivities(dashboardState.recentActivities),
        SizedBox(height: 80.h), // Bottom padding
      ],
    );
  }

  Widget _buildWelcomeSection(
    User? user,
    Organization? organization,
    Role? role,
  ) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (organization != null) ...[
              Text(
                organization.name,
                style: ThemeConfig.bodySmall.copyWith(
                  color: ThemeConfig.mediumGrayColor,
                ),
              ),
              SizedBox(height: 4.h),
            ],
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Welcome, ${user?.name ?? 'User'}!',
                    style: ThemeConfig.headline3,
                  ),
                ),
                if (role != null)
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 4.h,
                    ),
                    decoration: BoxDecoration(
                      color: ThemeConfig.primaryColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Text(
                      role.name,
                      style: ThemeConfig.bodySmall.copyWith(
                        color: ThemeConfig.primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSyncStatusBanner(SyncUIState syncState) {
    final isOffline = !syncState.isConnected;

    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: isOffline
            ? ThemeConfig.warningColor.withValues(alpha: 0.1)
            : ThemeConfig.infoColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(
          color: (isOffline ? ThemeConfig.warningColor : ThemeConfig.infoColor)
              .withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        children: [
          Icon(
            isOffline ? Icons.wifi_off : Icons.sync,
            size: 20.sp,
            color: isOffline ? ThemeConfig.warningColor : ThemeConfig.infoColor,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isOffline ? 'You are offline' : 'Sync in progress',
                  style: ThemeConfig.bodyMedium.copyWith(
                    color: isOffline ? ThemeConfig.warningColor : ThemeConfig.infoColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (syncState.pendingCount > 0 && !isOffline)
                  Text(
                    '${syncState.pendingCount} items waiting to sync',
                    style: ThemeConfig.bodySmall.copyWith(
                      color: ThemeConfig.mediumGrayColor,
                    ),
                  ),
              ],
            ),
          ),
          if (syncState.isSyncing)
            const SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
        ],
      ),
    );
  }

  Widget _buildStatisticsSection(DashboardStats stats) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Overview',
          style: ThemeConfig.headline4,
        ),
        SizedBox(height: 12.h),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          crossAxisSpacing: 12.w,
          mainAxisSpacing: 12.h,
          children: [
            DashboardStatsCard(
              title: 'Total Waste Records',
              value: '${stats.totalWasteRecords}',
              subtitle: 'All records',
              color: ThemeConfig.primaryColor,
              icon: Icons.delete_outline,
            ),
            DashboardStatsCard(
              title: 'Pending Approvals',
              value: '${stats.pendingApprovals}',
              subtitle: 'Needs attention',
              color: ThemeConfig.warningColor,
              icon: Icons.pending_actions,
            ),
            DashboardStatsCard(
              title: 'Approved Records',
              value: '${stats.approvedRecords}',
              subtitle: 'Completed',
              color: ThemeConfig.successColor,
              icon: Icons.check_circle_outline,
            ),
            DashboardStatsCard(
              title: 'Total Transportations',
              value: '${stats.totalTransportations}',
              subtitle: 'All shipments',
              color: ThemeConfig.secondaryColor,
              icon: Icons.local_shipping_outlined,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildProgressSection(DashboardStats stats) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Progress',
          style: ThemeConfig.headline4,
        ),
        SizedBox(height: 12.h),
        ProgressCard(
          title: 'Waste Records Approval',
          progress: stats.approvalCompletion / 100,
          label:
              '${stats.approvedRecords} of ${stats.submittedRecords} approved',
          color: ThemeConfig.primaryColor,
        ),
        SizedBox(height: 12.h),
        ProgressCard(
          title: 'Transportation Progress',
          progress: stats.transportationCompletion / 100,
          label:
              '${stats.deliveredTransportations} of ${stats.totalTransportations} delivered',
          color: ThemeConfig.secondaryColor,
        ),
      ],
    );
  }

  Widget _buildQuickActions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Actions',
          style: ThemeConfig.headline4,
        ),
        SizedBox(height: 12.h),
        Row(
          children: [
            Expanded(
              child: QuickActionCard(
                title: 'New Waste Record',
                icon: Icons.add_circle_outline,
                color: ThemeConfig.primaryColor,
                onTap: () {
                  // TODO: Navigate to waste record form (Phase 6)
                  _showComingSoon('Waste Record Form');
                },
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: QuickActionCard(
                title: 'New Transportation',
                icon: Icons.local_shipping_outlined,
                color: ThemeConfig.secondaryColor,
                onTap: () {
                  // TODO: Navigate to transportation form (Phase 7)
                  _showComingSoon('Transportation Form');
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildRecentActivities(List<RecentActivity> activities) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Recent Activity',
          style: ThemeConfig.headline4,
        ),
        SizedBox(height: 12.h),
        if (activities.isEmpty)
          Card(
            child: Padding(
              padding: EdgeInsets.all(24.w),
              child: Center(
                child: Column(
                  children: [
                    Icon(
                      Icons.inbox_outlined,
                      size: 48.sp,
                      color: ThemeConfig.mediumGrayColor,
                    ),
                    SizedBox(height: 12.h),
                    Text(
                      'No recent activity',
                      style: ThemeConfig.bodyMedium.copyWith(
                        color: ThemeConfig.mediumGrayColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
        else
          Card(
            child: ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: activities.length,
              separatorBuilder: (context, index) => const Divider(height: 1),
              padding: EdgeInsets.symmetric(vertical: 8.h),
              itemBuilder: (context, index) {
                final activity = activities[index];
                return _buildActivityTile(activity);
              },
            ),
          ),
      ],
    );
  }

  Widget _buildActivityTile(RecentActivity activity) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      leading: Container(
        width: 40.w,
        height: 40.w,
        decoration: BoxDecoration(
          color: _getActivityColor(activity.type).withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Icon(
          _getActivityIcon(activity.type),
          color: _getActivityColor(activity.type),
          size: 20.sp,
        ),
      ),
      title: Text(
        activity.title,
        style: ThemeConfig.bodyMedium,
      ),
      subtitle: Text(
        activity.description,
        style: ThemeConfig.bodySmall.copyWith(
          color: ThemeConfig.mediumGrayColor,
        ),
      ),
      trailing: StatusBadge(
        status: activity.status,
        count: 1,
      ),
      onTap: () {
        // TODO: Navigate to detail screen
        _showComingSoon('Activity Details');
      },
    );
  }

  Color _getActivityColor(String type) {
    switch (type) {
      case 'waste_record':
        return ThemeConfig.primaryColor;
      case 'transportation':
        return ThemeConfig.secondaryColor;
      case 'approval':
        return ThemeConfig.warningColor;
      default:
        return ThemeConfig.mediumGrayColor;
    }
  }

  IconData _getActivityIcon(String type) {
    switch (type) {
      case 'waste_record':
        return Icons.delete_outline;
      case 'transportation':
        return Icons.local_shipping_outlined;
      case 'approval':
        return Icons.approval;
      default:
        return Icons.notification_important_outlined;
    }
  }

  Future<void> _handleRefresh() async {
    await ref.read(dashboardProvider.notifier).refresh();
  }

  void _showProfileBottomSheet() {
    final authState = ref.read(authStateProvider);
    final user = authState.user;
    final permissions = authState.permissions;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.5,
        minChildSize: 0.3,
        maxChildSize: 0.8,
        expand: false,
        builder: (context, scrollController) => Container(
          padding: EdgeInsets.all(24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'Profile',
                    style: ThemeConfig.headline3,
                  ),
                  ],
                ),
                SizedBox(height: 24.h),
                if (user != null) ...[
                  _ProfileTile(
                    icon: Icons.person,
                    label: 'Name',
                    value: user.name,
                  ),
                  _ProfileTile(
                    icon: Icons.email,
                    label: 'Email',
                    value: user.email,
                  ),
                  _ProfileTile(
                    icon: Icons.badge,
                    label: 'User ID',
                    value: user.id,
                  ),
                ],
                SizedBox(height: 16.h),
                const Divider(),
                SizedBox(height: 16.h),
                Text(
                  'Permissions',
                  style: ThemeConfig.headline4,
                ),
                SizedBox(height: 12.h),
                Expanded(
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: permissions.take(10).length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.symmetric(vertical: 4.h),
                        child: Text(
                          '• ${permissions[index]}',
                          style: ThemeConfig.bodySmall,
                        ),
                      );
                    },
                  ),
                ),
              ],
          ),
        ),
      ),
    );
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        title: const Row(
          children: [
            Icon(Icons.logout, color: ThemeConfig.primaryColor),
            SizedBox(width: 12),
            Text('Logout'),
          ],
        ),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.of(context).pop();
              await ref.read(authStateProvider.notifier).logout();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: ThemeConfig.errorColor,
              foregroundColor: Colors.white,
            ),
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }

  void _showComingSoon(String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature coming soon!'),
        backgroundColor: ThemeConfig.infoColor,
        duration: const Duration(seconds: 2),
      ),
    );
  }
}

class _ProfileTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _ProfileTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        children: [
          Icon(icon, size: 20.sp, color: ThemeConfig.mediumGrayColor),
          SizedBox(width: 12.w),
          Text(label, style: ThemeConfig.bodyMedium),
          const Spacer(),
          Text(value, style: ThemeConfig.bodyMedium),
        ],
      ),
    );
  }
}
