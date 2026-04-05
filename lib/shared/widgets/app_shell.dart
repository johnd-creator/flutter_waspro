import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../core/auth/presentation/auth_state.dart';
import '../../core/config/router_config.dart' as app_router;
import '../../core/config/theme_config.dart';
import '../../features/sync/providers/sync_provider.dart';

final shellSyncStateProvider = Provider<SyncUIState>((ref) {
  return ref.watch(syncStateNotifierProvider);
});

final shellPermissionsProvider = Provider<List<String>>((ref) {
  return ref.watch(permissionsProvider);
});

class AppShell extends ConsumerWidget {
  final Widget child;

  const AppShell({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final location = GoRouterState.of(context).uri.path;
    final syncState = ref.watch(shellSyncStateProvider);
    final permissions = ref.watch(shellPermissionsProvider);
    final items = _visibleItems(permissions);
    final selectedIndex = _selectedIndex(items, location);

    return Scaffold(
      body: Column(
        children: [
          if (!syncState.isConnected || syncState.pendingCount > 0)
            _ShellBanner(syncState: syncState),
          Expanded(child: child),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) => context.go(items[index].path),
        destinations: [
          for (final item in items)
            NavigationDestination(
              icon: Stack(
                clipBehavior: Clip.none,
                children: [
                  Icon(item.icon),
                  if (item.path == app_router.RouterConfig.dashboardRoute &&
                      syncState.pendingCount > 0)
                    Positioned(
                      right: -8,
                      top: -4,
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.h),
                        decoration: BoxDecoration(
                          color: ThemeConfig.errorColor,
                          borderRadius: BorderRadius.circular(999.r),
                        ),
                        child: Text(
                          '${syncState.pendingCount}',
                          style: ThemeConfig.caption.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              label: item.label,
            ),
        ],
      ),
    );
  }

  List<_ShellItem> _visibleItems(List<String> permissions) {
    bool hasAccess(List<String> required) {
      if (required.isEmpty) return true;
      if (permissions.isEmpty) return true;
      return required.any(
        (permission) =>
            permissions.contains(permission) ||
            permissions.any((userPermission) => userPermission.startsWith(permission)),
      );
    }

    final items = <_ShellItem>[
      const _ShellItem(
        label: 'Dashboard',
        path: app_router.RouterConfig.dashboardRoute,
        icon: Icons.dashboard_outlined,
        requiredPermissions: ['dashboard', 'dashboard.view'],
      ),
      const _ShellItem(
        label: 'Waste',
        path: app_router.RouterConfig.wasteRecordsRoute,
        icon: Icons.delete_outline,
        requiredPermissions: ['waste_records', 'waste_records.view'],
      ),
      const _ShellItem(
        label: 'Transport',
        path: app_router.RouterConfig.transportationsRoute,
        icon: Icons.local_shipping_outlined,
        requiredPermissions: [
          'transportation',
          'transportation.view',
          'transportation.view_all',
          'transportation.view_own',
        ],
      ),
      const _ShellItem(
        label: 'Approvals',
        path: app_router.RouterConfig.approvalsRoute,
        icon: Icons.approval_outlined,
        requiredPermissions: ['approvals', 'approvals.view', 'waste_records.approve'],
      ),
      const _ShellItem(
        label: 'Profile',
        path: app_router.RouterConfig.profileRoute,
        icon: Icons.person_outline,
        requiredPermissions: [],
      ),
    ];

    final visible = items.where((item) => hasAccess(item.requiredPermissions)).toList();
    return visible.isEmpty ? [items.first, items.last] : visible;
  }

  int _selectedIndex(List<_ShellItem> items, String location) {
    final index = items.indexWhere((item) => location.startsWith(item.path));
    return index >= 0 ? index : 0;
  }
}

class _ShellItem {
  final String label;
  final String path;
  final IconData icon;
  final List<String> requiredPermissions;

  const _ShellItem({
    required this.label,
    required this.path,
    required this.icon,
    required this.requiredPermissions,
  });
}

class _ShellBanner extends StatelessWidget {
  final SyncUIState syncState;

  const _ShellBanner({required this.syncState});

  @override
  Widget build(BuildContext context) {
    final isOffline = !syncState.isConnected;
    final color = isOffline ? ThemeConfig.warningColor : ThemeConfig.infoColor;
    final message = isOffline
        ? 'Offline mode active. Changes will sync when connection returns.'
        : '${syncState.pendingCount} item(s) waiting to sync.';

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
      color: color.withValues(alpha: 0.12),
      child: SafeArea(
        bottom: false,
        child: Row(
          children: [
            Icon(
              isOffline ? Icons.wifi_off : Icons.sync,
              color: color,
              size: 18.sp,
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: Text(
                message,
                style: ThemeConfig.bodySmall.copyWith(
                  color: color,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ApprovalsPlaceholderScreen extends StatelessWidget {
  const ApprovalsPlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Approvals'),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(24.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.approval_outlined,
                size: 72.sp,
                color: ThemeConfig.infoColor,
              ),
              SizedBox(height: 16.h),
              Text(
                'Approval Queue Pending',
                style: ThemeConfig.headline3,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 8.h),
              Text(
                'Navigation shell is active. Approval workflows can be connected in the next phase.',
                style: ThemeConfig.bodyMedium,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
