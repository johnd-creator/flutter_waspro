import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/config/theme_config.dart';
import '../../../../shared/models/waste_record_model.dart';
import '../providers/waste_records_state.dart';
import '../screens/waste_record_form_screen.dart';

/// Waste Record Actions Handler
///
/// Consolidates all waste record action handlers with dialogs and confirmations
/// Provides consistent UX for submit, approve, reject, and delete operations
class WasteRecordActions {
  /// Submit waste record for approval
  static Future<bool> submitWasteRecord(
    BuildContext context,
    WidgetRef ref,
    String recordId,
    WasteRecordModel record,
  ) async {
    // Show confirmation dialog
    final confirmed = await _showConfirmationDialog(
      context: context,
      title: 'Submit for Approval',
      content: 'Are you sure you want to submit ${record.recordNumber} for approval?\n\n'
          'You will not be able to edit this record once submitted.',
      confirmText: 'Submit',
      icon: Icons.send_outlined,
      iconColor: ThemeConfig.primaryColor,
    );

    if (confirmed != true) return false;

    // Show loading indicator
    if (context.mounted) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const _LoadingDialog(message: 'Submitting...'),
      );
    }

    // Perform action
    final notifier = ref.read(wasteRecordDetailNotifierProvider(recordId).notifier);
    final success = await notifier.submitWasteRecord(recordId);

    // Close loading dialog
    if (context.mounted) {
      Navigator.of(context).pop();
    }

    // Show result
    if (success && context.mounted) {
      _showSuccessSnackBar(
        context: context,
        message: 'Waste record submitted successfully',
      );
      return true;
    } else if (context.mounted) {
      final state = ref.read(wasteRecordDetailNotifierProvider(recordId));
      _showErrorSnackBar(
        context: context,
        message: state.errorMessage ?? 'Failed to submit record',
      );
    }

    return false;
  }

  /// Approve waste record
  static Future<bool> approveWasteRecord(
    BuildContext context,
    WidgetRef ref,
    String recordId,
    WasteRecordModel record,
  ) async {
    // Show confirmation dialog
    final confirmed = await _showConfirmationDialog(
      context: context,
      title: 'Approve Waste Record',
      content: 'Are you sure you want to approve ${record.recordNumber}?\n\n'
          'Record: ${record.wasteType.name}\n'
          'Quantity: ${record.quantity} ${record.unit}\n'
          'Source: ${record.source}',
      confirmText: 'Approve',
      icon: Icons.check_circle_outline,
      iconColor: ThemeConfig.successColor,
    );

    if (confirmed != true) return false;

    // Show loading indicator
    if (context.mounted) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const _LoadingDialog(message: 'Approving...'),
      );
    }

    // Perform action
    final notifier = ref.read(wasteRecordDetailNotifierProvider(recordId).notifier);
    final success = await notifier.approveWasteRecord(recordId);

    // Close loading dialog
    if (context.mounted) {
      Navigator.of(context).pop();
    }

    // Show result
    if (success && context.mounted) {
      _showSuccessSnackBar(
        context: context,
        message: 'Waste record approved',
      );
      return true;
    } else if (context.mounted) {
      final state = ref.read(wasteRecordDetailNotifierProvider(recordId));
      _showErrorSnackBar(
        context: context,
        message: state.errorMessage ?? 'Failed to approve record',
      );
    }

    return false;
  }

  /// Reject waste record
  static Future<bool> rejectWasteRecord(
    BuildContext context,
    WidgetRef ref,
    String recordId,
    WasteRecordModel record,
  ) async {
    // Show confirmation dialog with reason input
    final result = await _showRejectionDialog(context, record);

    if (result != true) return false;

    // Show loading indicator
    if (context.mounted) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const _LoadingDialog(message: 'Rejecting...'),
      );
    }

    // Perform action
    final notifier = ref.read(wasteRecordDetailNotifierProvider(recordId).notifier);
    final success = await notifier.rejectWasteRecord(recordId);

    // Close loading dialog
    if (context.mounted) {
      Navigator.of(context).pop();
    }

    // Show result
    if (success && context.mounted) {
      _showSuccessSnackBar(
        context: context,
        message: 'Waste record rejected',
      );
      return true;
    } else if (context.mounted) {
      final state = ref.read(wasteRecordDetailNotifierProvider(recordId));
      _showErrorSnackBar(
        context: context,
        message: state.errorMessage ?? 'Failed to reject record',
      );
    }

    return false;
  }

  /// Delete waste record
  static Future<bool> deleteWasteRecord(
    BuildContext context,
    WidgetRef ref,
    String recordId,
    WasteRecordModel record,
  ) async {
    // Warning based on status
    String warning;
    if (record.status == 'approved') {
      warning = '⚠️ WARNING: This is an approved record. Deleting it may affect your records and compliance.\n\n'
          'This action cannot be undone!';
    } else if (record.status == 'submitted') {
      warning = 'This record is pending approval. Deleting it will cancel the approval request.\n\n'
          'This action cannot be undone!';
    } else {
      warning = 'This action cannot be undone!';
    }

    // Show confirmation dialog
    final confirmed = await _showConfirmationDialog(
      context: context,
      title: 'Delete Waste Record',
      content: 'Are you sure you want to delete ${record.recordNumber}?\n\n'
          '$warning',
      confirmText: 'Delete',
      icon: Icons.delete_forever,
      iconColor: ThemeConfig.errorColor,
      isDangerous: true,
    );

    if (confirmed != true) return false;

    // Show loading indicator
    if (context.mounted) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const _LoadingDialog(message: 'Deleting...'),
      );
    }

    // Perform action
    final notifier = ref.read(wasteRecordDetailNotifierProvider(recordId).notifier);
    final success = await notifier.deleteWasteRecord(recordId);

    // Close loading dialog
    if (context.mounted) {
      Navigator.of(context).pop();
    }

    // Show result
    if (success && context.mounted) {
      _showSuccessSnackBar(
        context: context,
        message: 'Waste record deleted',
      );

      // Navigate back to list
      Navigator.of(context).pop();
      return true;
    } else if (context.mounted) {
      final state = ref.read(wasteRecordDetailNotifierProvider(recordId));
      _showErrorSnackBar(
        context: context,
        message: state.errorMessage ?? 'Failed to delete record',
      );
    }

    return false;
  }

  /// Navigate to edit form
  static void navigateToEdit(
    BuildContext context,
    String recordId,
  ) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => WasteRecordFormScreen(recordId: recordId),
      ),
    );
  }

  /// Navigate to create form
  static void navigateToCreate(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const WasteRecordFormScreen(),
      ),
    );
  }

  // ============================================================================
  // PRIVATE HELPER METHODS
  // ============================================================================

  static Future<bool?> _showConfirmationDialog({
    required BuildContext context,
    required String title,
    required String content,
    required String confirmText,
    required IconData icon,
    required Color iconColor,
    bool isDangerous = false,
  }) async {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        title: Row(
          children: [
            Icon(icon, color: iconColor, size: 28.sp),
            SizedBox(width: 12.w),
            Expanded(
              child: Text(
                title,
                style: ThemeConfig.bodyLarge.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        content: Text(
          content,
          style: ThemeConfig.bodyMedium,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: isDangerous ? ThemeConfig.errorColor : iconColor,
              foregroundColor: Colors.white,
            ),
            child: Text(confirmText),
          ),
        ],
      ),
    );
  }

  static Future<bool?> _showRejectionDialog(
    BuildContext context,
    WasteRecordModel record,
  ) async {
    final reasonController = TextEditingController();

    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        title: const Row(
          children: [
            Icon(Icons.cancel_outlined, color: ThemeConfig.errorColor),
            SizedBox(width: 12),
            Text('Reject Waste Record'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Record: ${record.recordNumber}'),
            SizedBox(height: 8.h),
            const Text('Reason for rejection (optional):'),
            SizedBox(height: 8.h),
            TextField(
              controller: reasonController,
              maxLines: 3,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
                hintText: 'Enter reason...',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: ThemeConfig.errorColor,
              foregroundColor: Colors.white,
            ),
            child: const Text('Reject'),
          ),
        ],
      ),
    );
  }

  static void _showSuccessSnackBar({
    required BuildContext context,
    required String message,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white),
            SizedBox(width: 12.w),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: ThemeConfig.successColor,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  static void _showErrorSnackBar({
    required BuildContext context,
    required String message,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.error, color: Colors.white),
            SizedBox(width: 12.w),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: ThemeConfig.errorColor,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 4),
        action: SnackBarAction(
          label: 'Dismiss',
          textColor: Colors.white,
          onPressed: () {},
        ),
      ),
    );
  }
}

/// Loading Dialog Widget
class _LoadingDialog extends StatelessWidget {
  final String message;

  const _LoadingDialog({required this.message});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
      ),
      content: Row(
        children: [
          const CircularProgressIndicator(),
          SizedBox(width: 16.w),
          Expanded(
            child: Text(
              message,
              style: ThemeConfig.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}
