import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/config/theme_config.dart';
import '../../../../shared/models/transportation_model.dart';
import '../providers/transportations_state.dart';
import 'transportation_form_screen.dart';

/// Transportation Detail Screen
///
/// Shows detailed information about a transportation
/// Displays action buttons based on permissions and transportation status
/// Supports offline mode with sync status indicators
class TransportationDetailScreen extends ConsumerStatefulWidget {
  final String transportationId;

  const TransportationDetailScreen({super.key, required this.transportationId});

  @override
  ConsumerState<TransportationDetailScreen> createState() => _TransportationDetailScreenState();
}

class _TransportationDetailScreenState extends ConsumerState<TransportationDetailScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        ref.read(transportationDetailNotifierProvider(widget.transportationId).notifier)
            .loadTransportation(widget.transportationId));
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(transportationDetailNotifierProvider(widget.transportationId));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Transportation Details'),
        actions: [
          if (state.transportation != null && state.transportation!.allowedActions.contains('update'))
            IconButton(
              icon: const Icon(Icons.edit),
              onPressed: () => _navigateToEdit(),
            ),
          if (state.transportation != null && state.transportation!.allowedActions.contains('delete'))
            IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () => _showDeleteDialog(),
            ),
        ],
      ),
      body: state.isLoading
          ? _buildLoading()
          : state.errorMessage != null
              ? _buildError(state.errorMessage!)
              : state.transportation == null
                  ? _buildNotFound()
                  : _buildDetail(state.transportation!),
      floatingActionButton: _buildActionButtons(state),
    );
  }

  Widget _buildDetail(TransportationModel transportation) {
    return RefreshIndicator(
      onRefresh: () =>
          ref.read(transportationDetailNotifierProvider(widget.transportationId).notifier)
              .loadTransportation(widget.transportationId),
      child: ListView(
        padding: EdgeInsets.all(16.w),
        children: [
          // Status and sync status
          _buildStatusHeader(transportation),

          SizedBox(height: 24.h),

          // Transportation number
          _buildSection(
            title: 'Transportation Number',
            content: transportation.transportationNumber,
            icon: Icons.tag,
          ),

          SizedBox(height: 16.h),

          // Date and time
          _buildSection(
            title: 'Date',
            content: _formatDateTime(transportation.date),
            icon: Icons.calendar_today,
          ),

          SizedBox(height: 16.h),

          // Waste record information
          _buildSection(
            title: 'Waste Record',
            content: '${transportation.wasteRecord.recordNumber}\n'
                '${transportation.wasteRecord.wasteType.name} - ${transportation.wasteRecord.source}',
            icon: Icons.delete_outline,
            color: ThemeConfig.primaryColor,
          ),

          SizedBox(height: 16.h),

          // Quantity
          _buildSection(
            title: 'Quantity',
            content: '${transportation.quantity} ${transportation.unit} '
                'of ${transportation.wasteRecord.quantity} ${transportation.wasteRecord.unit}',
            icon: Icons.scale,
            color: ThemeConfig.primaryColor,
          ),

          SizedBox(height: 16.h),

          // Vendor information
          _buildSection(
            title: 'Vendor',
            content: transportation.vendor.name,
            icon: Icons.local_shipping,
            color: ThemeConfig.secondaryColor,
          ),

          SizedBox(height: 16.h),

          // Divider
          const Divider(),
          SizedBox(height: 16.h),

          // Created by
          _buildUserSection(
            title: 'Created By',
            user: transportation.createdBy,
            timestamp: transportation.createdAt,
            icon: Icons.person_add,
          ),

          SizedBox(height: 16.h),

          // Dispatched by (if dispatched)
          if (transportation.dispatchedBy != null) ...[
            _buildUserSection(
              title: 'Dispatched By',
              user: transportation.dispatchedBy!,
              timestamp: transportation.dispatchedAt!,
              icon: Icons.local_shipping,
            ),
            SizedBox(height: 16.h),
          ],

          // Delivered by (if delivered)
          if (transportation.deliveredBy != null) ...[
            _buildUserSection(
              title: 'Delivered By',
              user: transportation.deliveredBy!,
              timestamp: transportation.deliveredAt!,
              icon: Icons.check_circle,
            ),
            SizedBox(height: 16.h),
          ],

          // Timestamps
          _buildSection(
            title: 'Last Updated',
            content: _formatDateTime(transportation.updatedAt),
            icon: Icons.update,
          ),

          SizedBox(height: 80.h), // Bottom padding for FAB
        ],
      ),
    );
  }

  Widget _buildStatusHeader(TransportationModel transportation) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          children: [
            // Status badge
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _StatusIndicator(status: transportation.status),
                SizedBox(width: 8.w),
                Text(
                  transportation.status.toUpperCase(),
                  style: ThemeConfig.bodyMedium.copyWith(
                    fontWeight: FontWeight.bold,
                    color: _getStatusColor(transportation.status),
                  ),
                ),
              ],
            ),
            SizedBox(height: 8.h),
            // Sync status
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.cloud_sync,
                  size: 16.sp,
                  color: ThemeConfig.mediumGrayColor,
                ),
                SizedBox(width: 4.w),
                Text(
                  !transportation.allowedActions.contains('sync')
                      ? 'Synced with server'
                      : 'Pending sync',
                  style: ThemeConfig.bodySmall.copyWith(
                    color: ThemeConfig.mediumGrayColor,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required String content,
    required IconData icon,
    Color? color,
  }) {
    return Card(
      child: ListTile(
        leading: Icon(
          icon,
          color: color ?? ThemeConfig.primaryColor,
          size: 24.sp,
        ),
        title: Text(
          title,
          style: ThemeConfig.bodySmall.copyWith(
            color: ThemeConfig.mediumGrayColor,
          ),
        ),
        subtitle: Text(
          content,
          style: ThemeConfig.bodyMedium,
        ),
      ),
    );
  }

  Widget _buildUserSection({
    required String title,
    required dynamic user,
    required DateTime timestamp,
    required IconData icon,
  }) {
    return Card(
      child: ListTile(
        leading: Icon(
          icon,
          color: ThemeConfig.secondaryColor,
          size: 24.sp,
        ),
        title: Text(
          title,
          style: ThemeConfig.bodySmall.copyWith(
            color: ThemeConfig.mediumGrayColor,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              user.name,
              style: ThemeConfig.bodyMedium,
            ),
            Text(
              _formatDateTime(timestamp),
              style: ThemeConfig.bodySmall.copyWith(
                color: ThemeConfig.mediumGrayColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget? _buildActionButtons(TransportationDetailState state) {
    if (state.transportation == null) return null;

    final allowedActions = state.transportation!.allowedActions;
    final status = state.transportation!.status;

    // Show FAB based on status and permissions
    if (status == 'pending' && allowedActions.contains('dispatch')) {
      return FloatingActionButton.extended(
        onPressed: state.isDispatching
            ? null
            : () => _handleDispatch(state),
        icon: state.isDispatching
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : const Icon(Icons.local_shipping),
        label: const Text('Dispatch'),
        backgroundColor: ThemeConfig.secondaryColor,
      );
    }

    if (status == 'dispatched' && allowedActions.contains('deliver')) {
      return FloatingActionButton.extended(
        onPressed: state.isDelivering
            ? null
            : () => _handleDeliver(state),
        icon: state.isDelivering
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : const Icon(Icons.check_circle),
        label: const Text('Deliver'),
        backgroundColor: ThemeConfig.successColor,
      );
    }

    return null;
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
              'Error loading transportation',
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
                ref.read(transportationDetailNotifierProvider(widget.transportationId).notifier)
                    .loadTransportation(widget.transportationId);
              },
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotFound() {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off,
              size: 64.sp,
              color: ThemeConfig.mediumGrayColor,
            ),
            SizedBox(height: 16.h),
            Text(
              'Transportation not found',
              style: ThemeConfig.headline4,
            ),
            SizedBox(height: 8.h),
            Text(
              'The transportation you\'re looking for doesn\'t exist',
              style: ThemeConfig.bodyMedium.copyWith(
                color: ThemeConfig.mediumGrayColor,
              ),
            ),
            SizedBox(height: 24.h),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Go Back'),
            ),
          ],
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return ThemeConfig.statusPendingColor;
      case 'dispatched':
        return ThemeConfig.statusDispatchedColor;
      case 'delivered':
        return ThemeConfig.statusApprovedColor;
      case 'cancelled':
        return ThemeConfig.statusRejectedColor;
      default:
        return ThemeConfig.mediumGrayColor;
    }
  }

  String _formatDateTime(DateTime dateTime) {
    return '${dateTime.day}/${dateTime.month}/${dateTime.year} ${dateTime.hour}:${dateTime.minute}';
  }

  void _handleDispatch(TransportationDetailState state) async {
    // TODO: Get user ID from auth state
    final userId = 'user_id';

    final success = await ref.read(transportationDetailNotifierProvider(widget.transportationId).notifier)
        .dispatchTransportation(widget.transportationId, userId);

    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Transportation dispatched successfully'),
          backgroundColor: ThemeConfig.successColor,
        ),
      );
    } else if (mounted && state.errorMessage != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(state.errorMessage!),
          backgroundColor: ThemeConfig.errorColor,
        ),
      );
    }
  }

  void _handleDeliver(TransportationDetailState state) async {
    // TODO: Get user ID from auth state
    final userId = 'user_id';

    final success = await ref.read(transportationDetailNotifierProvider(widget.transportationId).notifier)
        .deliverTransportation(widget.transportationId, userId);

    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Transportation delivered successfully'),
          backgroundColor: ThemeConfig.successColor,
        ),
      );
    } else if (mounted && state.errorMessage != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(state.errorMessage!),
          backgroundColor: ThemeConfig.errorColor,
        ),
      );
    }
  }

  void _showDeleteDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        title: const Row(
          children: [
            Icon(Icons.delete, color: ThemeConfig.errorColor),
            SizedBox(width: 12),
            Text('Delete Transportation'),
          ],
        ),
        content: const Text('Are you sure you want to delete this transportation? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              final navigator = Navigator.of(context);
              final messenger = ScaffoldMessenger.of(context);
              navigator.pop();
              final success = await ref.read(
                transportationDetailNotifierProvider(widget.transportationId).notifier,
              ).deleteTransportation(widget.transportationId);

              if (success && mounted) {
                navigator.pop(); // Go back to list
                messenger.showSnackBar(
                  const SnackBar(
                    content: Text('Transportation deleted'),
                    backgroundColor: ThemeConfig.successColor,
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: ThemeConfig.errorColor,
              foregroundColor: Colors.white,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _navigateToEdit() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => TransportationFormScreen(
          transportationId: widget.transportationId,
        ),
      ),
    );
  }
}

/// Status Indicator Widget
class _StatusIndicator extends StatelessWidget {
  final String status;

  const _StatusIndicator({required this.status});

  @override
  Widget build(BuildContext context) {
    Color color;
    IconData icon;

    switch (status.toLowerCase()) {
      case 'pending':
        color = ThemeConfig.statusPendingColor;
        icon = Icons.pending_outlined;
        break;
      case 'dispatched':
        color = ThemeConfig.statusDispatchedColor;
        icon = Icons.local_shipping_outlined;
        break;
      case 'delivered':
        color = ThemeConfig.statusApprovedColor;
        icon = Icons.done_all_outlined;
        break;
      case 'cancelled':
        color = ThemeConfig.statusRejectedColor;
        icon = Icons.cancel_outlined;
        break;
      default:
        color = ThemeConfig.mediumGrayColor;
        icon = Icons.help_outline;
    }

    return Container(
      width: 48.w,
      height: 48.w,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(
        icon,
        color: color,
        size: 24.sp,
      ),
    );
  }
}
