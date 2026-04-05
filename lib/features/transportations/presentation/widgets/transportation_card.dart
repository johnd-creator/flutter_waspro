import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/config/theme_config.dart';
import '../../../../shared/models/transportation_model.dart';

/// Transportation Card Widget
///
/// Displays a transportation in a card format
/// Shows sync status, record details, and status badge
class TransportationCard extends StatelessWidget {
  final TransportationModel transportation;
  final VoidCallback onTap;

  const TransportationCard({
    super.key,
    required this.transportation,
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
              // Header: Transportation number, status, sync status
              Row(
                children: [
                  Expanded(
                    child: Text(
                      transportation.transportationNumber,
                      style: ThemeConfig.bodyMedium.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  // Status badge
                  _StatusBadge(status: transportation.status),
                  SizedBox(width: 8.w),
                  // Sync status indicator
                  _SyncIndicator(
                    isSynced: !transportation.allowedActions.contains('sync'),
                  ),
                ],
              ),
              SizedBox(height: 12.h),

              // Waste record and quantity
              Row(
                children: [
                  Icon(
                    Icons.delete_outline,
                    size: 20.sp,
                    color: ThemeConfig.primaryColor,
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          transportation.wasteRecord.recordNumber,
                          style: ThemeConfig.bodyMedium,
                        ),
                        Text(
                          '${transportation.wasteRecord.wasteType.name} - ${transportation.wasteRecord.source}',
                          style: ThemeConfig.bodySmall.copyWith(
                            color: ThemeConfig.mediumGrayColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    '${transportation.quantity} ${transportation.unit}',
                    style: ThemeConfig.bodyMedium.copyWith(
                      fontWeight: FontWeight.w600,
                      color: ThemeConfig.primaryColor,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8.h),

              // Vendor and date
              Row(
                children: [
                  Icon(
                    Icons.local_shipping_outlined,
                    size: 16.sp,
                    color: ThemeConfig.secondaryColor,
                  ),
                  SizedBox(width: 4.w),
                  Expanded(
                    child: Text(
                      transportation.vendor.name,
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
                    _formatDate(transportation.date),
                    style: ThemeConfig.bodySmall.copyWith(
                      color: ThemeConfig.mediumGrayColor,
                    ),
                  ),
                ],
              ),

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
                    'Created by ${transportation.createdBy.name}',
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

  IconData get _getStatusIcon {
    switch (status.toLowerCase()) {
      case 'pending':
        return Icons.pending_outlined;
      case 'dispatched':
        return Icons.local_shipping_outlined;
      case 'delivered':
        return Icons.done_all_outlined;
      case 'cancelled':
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
