import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/config/theme_config.dart';
import '../../../../shared/models/waste_record_model.dart';
import '../providers/waste_records_state.dart';
import 'waste_record_form_screen.dart';

/// Waste Record Detail Screen
///
/// Shows detailed information about a waste record
/// Displays action buttons based on permissions and record status
/// Supports offline mode with sync status indicators
class WasteRecordDetailScreen extends ConsumerStatefulWidget {
  final String recordId;

  const WasteRecordDetailScreen({super.key, required this.recordId});

  @override
  ConsumerState<WasteRecordDetailScreen> createState() => _WasteRecordDetailScreenState();
}

class _WasteRecordDetailScreenState extends ConsumerState<WasteRecordDetailScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        ref.read(wasteRecordDetailNotifierProvider(widget.recordId).notifier).loadWasteRecord(widget.recordId));
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(wasteRecordDetailNotifierProvider(widget.recordId));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Waste Record Details'),
        actions: [
          if (state.record != null && state.record!.allowedActions.contains('update'))
            IconButton(
              icon: const Icon(Icons.edit),
              onPressed: () => _navigateToEdit(),
            ),
          if (state.record != null && state.record!.allowedActions.contains('delete'))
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
              : state.record == null
                  ? _buildNotFound()
                  : _buildDetail(state.record!),
      floatingActionButton: _buildActionButtons(state),
    );
  }

  Widget _buildDetail(WasteRecordModel record) {
    return RefreshIndicator(
      onRefresh: () =>
          ref.read(wasteRecordDetailNotifierProvider(widget.recordId).notifier).loadWasteRecord(widget.recordId),
      child: ListView(
        padding: EdgeInsets.all(16.w),
        children: [
          // Status and sync status
          _buildStatusHeader(record),

          SizedBox(height: 24.h),

          // Record number
          _buildSection(
            title: 'Record Number',
            content: record.recordNumber,
            icon: Icons.tag,
          ),

          SizedBox(height: 16.h),

          // Date and time
          _buildSection(
            title: 'Date',
            content: _formatDateTime(record.date),
            icon: Icons.calendar_today,
          ),

          SizedBox(height: 16.h),

          // Waste type
          _buildSection(
            title: 'Waste Type',
            content: record.wasteType.name,
            icon: Icons.delete_outline,
            color: ThemeConfig.primaryColor,
          ),

          SizedBox(height: 16.h),

          // Quantity
          _buildSection(
            title: 'Quantity',
            content: '${record.quantity} ${record.unit}',
            icon: Icons.scale,
            color: ThemeConfig.primaryColor,
          ),

          SizedBox(height: 16.h),

          // Source
          _buildSection(
            title: 'Source',
            content: record.source,
            icon: Icons.location_on,
          ),

          SizedBox(height: 16.h),

          // Description (if present)
          if (record.description != null && record.description!.isNotEmpty) ...[
            _buildSection(
              title: 'Description',
              content: record.description!,
              icon: Icons.description,
            ),
            SizedBox(height: 16.h),
          ],

          // Notes (if present)
          if (record.notes != null && record.notes!.isNotEmpty) ...[
            _buildSection(
              title: 'Notes',
              content: record.notes!,
              icon: Icons.note,
            ),
            SizedBox(height: 16.h),
          ],

          // Divider
          const Divider(),
          SizedBox(height: 16.h),

          // Created by
          _buildUserSection(
            title: 'Created By',
            user: record.createdBy,
            timestamp: record.createdAt,
            icon: Icons.person_add,
          ),

          SizedBox(height: 16.h),

          // Submitted by (if submitted)
          if (record.submittedBy != null) ...[
            _buildUserSection(
              title: 'Submitted By',
              user: record.submittedBy!,
              timestamp: record.submittedAt!,
              icon: Icons.send,
            ),
            SizedBox(height: 16.h),
          ],

          // Approved by (if approved)
          if (record.approvedBy != null) ...[
            _buildUserSection(
              title: 'Approved By',
              user: record.approvedBy!,
              timestamp: record.approvedAt!,
              icon: Icons.check_circle,
            ),
            SizedBox(height: 16.h),
          ],

          // Timestamps
          _buildSection(
            title: 'Last Updated',
            content: _formatDateTime(record.updatedAt),
            icon: Icons.update,
          ),

          SizedBox(height: 80.h), // Bottom padding for FAB
        ],
      ),
    );
  }

  Widget _buildStatusHeader(WasteRecordModel record) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          children: [
            // Status badge
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _StatusIndicator(status: record.status),
                SizedBox(width: 8.w),
                Text(
                  record.status.toUpperCase(),
                  style: ThemeConfig.bodyMedium.copyWith(
                    fontWeight: FontWeight.bold,
                    color: _getStatusColor(record.status),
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
                  record.allowedActions.contains('isSynced')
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

  Widget? _buildActionButtons(WasteRecordDetailState state) {
    if (state.record == null) return null;

    final allowedActions = state.record!.allowedActions;
    final status = state.record!.status;

    // Show FAB based on status and permissions
    if (status == 'draft' && allowedActions.contains('submit')) {
      return FloatingActionButton.extended(
        onPressed: state.isSubmitting
            ? null
            : () => _handleSubmit(state),
        icon: state.isSubmitting
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : const Icon(Icons.send),
        label: const Text('Submit'),
        backgroundColor: ThemeConfig.primaryColor,
      );
    }

    if (status == 'submitted' && allowedActions.contains('approve')) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton.extended(
            heroTag: 'reject',
            onPressed: state.isRejecting
                ? null
                : () => _handleReject(state),
            icon: state.isRejecting
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2, color: Colors.red),
                  )
                : const Icon(Icons.close),
            label: const Text('Reject'),
            backgroundColor: ThemeConfig.errorColor,
          ),
          SizedBox(width: 12.w),
          FloatingActionButton.extended(
            heroTag: 'approve',
            onPressed: state.isApproving
                ? null
                : () => _handleApprove(state),
            icon: state.isApproving
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.check),
            label: const Text('Approve'),
            backgroundColor: ThemeConfig.successColor,
          ),
        ],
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
              'Error loading record',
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
                ref.read(wasteRecordDetailNotifierProvider(widget.recordId).notifier).loadWasteRecord(widget.recordId);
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
              'Record not found',
              style: ThemeConfig.headline4,
            ),
            SizedBox(height: 8.h),
            Text(
              'The waste record you\'re looking for doesn\'t exist',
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
      case 'draft':
        return ThemeConfig.statusDraftColor;
      case 'submitted':
        return ThemeConfig.statusSubmittedColor;
      case 'approved':
        return ThemeConfig.statusApprovedColor;
      case 'rejected':
        return ThemeConfig.statusRejectedColor;
      default:
        return ThemeConfig.mediumGrayColor;
    }
  }

  String _formatDateTime(DateTime dateTime) {
    return '${dateTime.day}/${dateTime.month}/${dateTime.year} ${dateTime.hour}:${dateTime.minute}';
  }

  void _handleSubmit(WasteRecordDetailState state) async {
    final success = await ref.read(wasteRecordDetailNotifierProvider(widget.recordId).notifier).submitWasteRecord(widget.recordId);

    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Waste record submitted successfully'),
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

  void _handleApprove(WasteRecordDetailState state) async {
    final success = await ref.read(wasteRecordDetailNotifierProvider(widget.recordId).notifier).approveWasteRecord(widget.recordId);

    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Waste record approved'),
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

  void _handleReject(WasteRecordDetailState state) async {
    final success = await ref.read(wasteRecordDetailNotifierProvider(widget.recordId).notifier).rejectWasteRecord(widget.recordId);

    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Waste record rejected'),
          backgroundColor: ThemeConfig.warningColor,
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
            Text('Delete Record'),
          ],
        ),
        content: const Text('Are you sure you want to delete this waste record? This action cannot be undone.'),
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
              final success = await ref.read(wasteRecordDetailNotifierProvider(widget.recordId).notifier).deleteWasteRecord(widget.recordId);

              if (success && mounted) {
                navigator.pop(); // Go back to list
                messenger.showSnackBar(
                  const SnackBar(
                    content: Text('Waste record deleted'),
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
        builder: (context) => WasteRecordFormScreen(recordId: widget.recordId),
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
      case 'draft':
        color = ThemeConfig.statusDraftColor;
        icon = Icons.edit;
        break;
      case 'submitted':
        color = ThemeConfig.statusSubmittedColor;
        icon = Icons.send_outlined;
        break;
      case 'approved':
        color = ThemeConfig.statusApprovedColor;
        icon = Icons.check_circle_outline;
        break;
      case 'rejected':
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
