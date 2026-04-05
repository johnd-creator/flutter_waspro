import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/config/theme_config.dart';

/// Dashboard Stats Card
class DashboardStatsCard extends StatelessWidget {
  final String title;
  final String value;
  final String? subtitle;
  final Color? color;
  final IconData? icon;
  final VoidCallback? onTap;

  const DashboardStatsCard({
    super.key,
    required this.title,
    required this.value,
    this.subtitle,
    this.color,
    this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12.r),
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  if (icon != null) ...[
                    Icon(
                      icon,
                      size: 20.sp,
                      color: color ?? ThemeConfig.primaryColor,
                    ),
                    SizedBox(width: 8.w),
                  ],
                  Expanded(
                    child: Text(
                      title,
                      style: ThemeConfig.bodySmall.copyWith(
                        color: ThemeConfig.mediumGrayColor,
                      ),
                    ),
                    ),
                  ],
                ),
              SizedBox(height: 8.h),
              Text(
                value,
                style: ThemeConfig.headline3.copyWith(
                  color: color ?? ThemeConfig.darkGrayColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (subtitle != null)
                Text(
                  subtitle!,
                  style: ThemeConfig.bodySmall.copyWith(
                    color: ThemeConfig.mediumGrayColor,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Progress Card
class ProgressCard extends StatelessWidget {
  final String title;
  final double progress; // 0.0 to 1.0
  final String? label;
  final Color? color;

  const ProgressCard({
    super.key,
    required this.title,
    required this.progress,
    this.label,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final percentage = (progress * 100).toInt();

    return Card(
      elevation: 2,
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: ThemeConfig.bodyMedium,
                ),
                Text(
                  '$percentage%',
                  style: ThemeConfig.bodySmall.copyWith(
                    color: color ?? ThemeConfig.primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            SizedBox(height: 8.h),
            ClipRRect(
              borderRadius: BorderRadius.circular(4.r),
              child: LinearProgressIndicator(
                value: progress,
                backgroundColor: ThemeConfig.lightGrayColor,
                valueColor: AlwaysStoppedAnimation<Color>(
                  color ?? ThemeConfig.primaryColor,
                ),
                minHeight: 8.h,
              ),
            ),
            if (label != null) ...[
              SizedBox(height: 4.h),
              Text(
                label!,
                style: ThemeConfig.bodySmall.copyWith(
                  color: ThemeConfig.mediumGrayColor,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Quick Action Card
class QuickActionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const QuickActionCard({
    super.key,
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12.r),
        child: Container(
          padding: EdgeInsets.all(16.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 48.w,
                height: 48.w,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Icon(
                  icon,
                  size: 24.sp,
                  color: color,
                ),
              ),
              SizedBox(height: 12.h),
              Text(
                title,
                style: ThemeConfig.bodySmall.copyWith(
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Status Badge
class StatusBadge extends StatelessWidget {
  final String status;
  final int count;

  const StatusBadge({
    super.key,
    required this.status,
    required this.count,
  });

  Color get _getStatusColor {
    switch (status.toLowerCase()) {
      case 'draft':
        return ThemeConfig.statusDraftColor;
      case 'submitted':
        return ThemeConfig.statusSubmittedColor;
      case 'approved':
      case 'delivered':
        return ThemeConfig.statusApprovedColor;
      case 'rejected':
      case 'cancelled':
        return ThemeConfig.statusRejectedColor;
      case 'pending':
        return ThemeConfig.statusPendingColor;
      case 'dispatched':
        return ThemeConfig.statusDispatchedColor;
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
      case 'pending':
        return Icons.pending_outlined;
      case 'dispatched':
        return Icons.local_shipping_outlined;
      case 'delivered':
        return Icons.done_all_outlined;
      default:
        return Icons.help_outline;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (count == 0) return const SizedBox.shrink();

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
            '$count',
            style: ThemeConfig.bodySmall.copyWith(
              color: _getStatusColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
