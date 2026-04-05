import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/config/theme_config.dart';
import '../../../../shared/models/waste_record_model.dart';

/// Waste Record Card Widget
///
/// Displays a waste record in a card format
/// Shows sync status, record details, and status badge
class WasteRecordCard extends StatelessWidget {
  final WasteRecordModel record;
  final VoidCallback onTap;

  const WasteRecordCard({
    super.key,
    required this.record,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.only(bottom: 12.h),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12.r),
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header: Record number, status, sync status
              Row(
                children: [
                  Expanded(
                    child: Text(
                      record.recordNumber,
                      style: ThemeConfig.bodyMedium.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  // Status badge
                  _StatusBadge(status: record.status),
                  SizedBox(width: 8.w),
                  // Sync status indicator
                  _SyncIndicator(
                    isSynced: !record.allowedActions.contains('sync'),
                  ),
                ],
              ),
              SizedBox(height: 12.h),

              // Waste type and quantity
              Row(
                children: [
                  Icon(
                    Icons.delete_outline,
                    size: 20.sp,
                    color: ThemeConfig.primaryColor,
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      record.wasteType.name,
                      style: ThemeConfig.bodyMedium,
                    ),
                  ),
                  Text(
                    '${record.quantity} ${record.unit}',
                    style: ThemeConfig.bodyMedium.copyWith(
                      fontWeight: FontWeight.w600,
                      color: ThemeConfig.primaryColor,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8.h),

              // Source and date
              Row(
                children: [
                  Icon(
                    Icons.location_on_outlined,
                    size: 16.sp,
                    color: ThemeConfig.mediumGrayColor,
                  ),
                  SizedBox(width: 4.w),
                  Expanded(
                    child: Text(
                      record.source,
                      style: ThemeConfig.bodySmall.copyWith(
                        color: ThemeConfig.mediumGrayColor,
                      ),
                    ),
                  ),
                  Icon(
                    Icons.calendar_today_outlined,
                    size: 16.sp,
                    color: ThemeConfig.mediumGrayColor,
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    _formatDate(record.date),
                    style: ThemeConfig.bodySmall.copyWith(
                      color: ThemeConfig.mediumGrayColor,
                    ),
                  ),
                ],
              ),

              // Description (if present)
              if (record.description != null && record.description!.isNotEmpty) ...[
                SizedBox(height: 8.h),
                Text(
                  record.description!,
                  style: ThemeConfig.bodySmall.copyWith(
                    color: ThemeConfig.mediumGrayColor,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],

              // Footer: Created by
              SizedBox(height: 8.h),
              Row(
                children: [
                  Icon(
                    Icons.person_outline,
                    size: 16.sp,
                    color: ThemeConfig.mediumGrayColor,
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    'Created by ${record.createdBy.name}',
                    style: ThemeConfig.bodySmall.copyWith(
                      color: ThemeConfig.mediumGrayColor,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}

/// Status Badge Widget
class _StatusBadge extends StatelessWidget {
  final String status;

  const _StatusBadge({required this.status});

  Color get _getStatusColor {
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

  IconData get _getStatusIcon {
    switch (status.toLowerCase()) {
      case 'draft':
        return Icons.edit;
      case 'submitted':
        return Icons.send_outlined;
      case 'approved':
        return Icons.check_circle_outline;
      case 'rejected':
        return Icons.cancel_outlined;
      default:
        return Icons.help_outline;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: _getStatusColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: _getStatusColor.withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            _getStatusIcon,
            size: 12.sp,
            color: _getStatusColor,
          ),
          SizedBox(width: 4.w),
          Text(
            status.toUpperCase(),
            style: ThemeConfig.bodySmall.copyWith(
              color: _getStatusColor,
              fontWeight: FontWeight.bold,
              fontSize: 10.sp,
            ),
          ),
        ],
      ),
    );
  }
}

/// Sync Indicator Widget
class _SyncIndicator extends StatelessWidget {
  final bool isSynced;

  const _SyncIndicator({required this.isSynced});

  @override
  Widget build(BuildContext context) {
    return Icon(
      isSynced ? Icons.cloud_done : Icons.cloud_upload,
      size: 16.sp,
      color: isSynced ? ThemeConfig.successColor : ThemeConfig.warningColor,
    );
  }
}
