import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/config/theme_config.dart';
import '../../../../shared/models/transportation_model.dart';
import '../providers/transportations_state.dart';
import '../screens/transportation_form_screen.dart';

/// Transportation Actions Handler
///
/// Consolidates all transportation action handlers with dialogs and confirmations
/// Provides consistent UX for dispatch, deliver, cancel, and delete operations
class TransportationActions {
  /// Dispatch transportation
  static Future<bool> dispatchTransportation(
    BuildContext context,
    WidgetRef ref,
    String transportationId,
    TransportationModel transportation,
  ) async {
    // Show confirmation dialog
    final confirmed = await _showConfirmationDialog(
      context: context,
      title: 'Dispatch Transportation',
      content: 'Are you sure you want to dispatch ${transportation.transportationNumber}?\n\n'
          'Record: ${transportation.wasteRecord.recordNumber}\n'
          'Quantity: ${transportation.quantity} ${transportation.unit}\n'
          'Vendor: ${transportation.vendor.name}',
      confirmText: 'Dispatch',
      icon: Icons.local_shipping,
      iconColor: ThemeConfig.secondaryColor,
    );

    if (confirmed != true) return false;

    // Show loading indicator
    if (context.mounted) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const _LoadingDialog(message: 'Dispatching...'),
      );
    }

    // TODO: Get user ID from auth state
    final userId = 'user_id';

    // Perform action
    final notifier = ref.read(transportationDetailNotifierProvider(transportationId).notifier);
    final success = await notifier.dispatchTransportation(transportationId, userId);

    // Close loading dialog
    if (context.mounted) {
      Navigator.of(context).pop();
    }

    // Show result
    if (success && context.mounted) {
      _showSuccessSnackBar(
        context: context,
        message: 'Transportation dispatched successfully',
      );
      return true;
    } else if (context.mounted) {
      final state = ref.read(transportationDetailNotifierProvider(transportationId));
      _showErrorSnackBar(
        context: context,
        message: state.errorMessage ?? 'Failed to dispatch transportation',
      );
    }

    return false;
  }

  /// Deliver transportation
  static Future<bool> deliverTransportation(
    BuildContext context,
    WidgetRef ref,
    String transportationId,
    TransportationModel transportation,
  ) async {
    // Show confirmation dialog
    final confirmed = await _showConfirmationDialog(
      context: context,
      title: 'Confirm Delivery',
      content: 'Has the vendor received the waste materials?\n\n'
          'Transportation: ${transportation.transportationNumber}\n'
          'Vendor: ${transportation.vendor.name}\n'
          'Quantity: ${transportation.quantity} ${transportation.unit}',
      confirmText: 'Confirm Delivery',
      icon: Icons.check_circle,
      iconColor: ThemeConfig.successColor,
    );

    if (confirmed != true) return false;

    // Show loading indicator
    if (context.mounted) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const _LoadingDialog(message: 'Confirming delivery...'),
      );
    }

    // TODO: Get user ID from auth state
    final userId = 'user_id';

    // Perform action
    final notifier = ref.read(transportationDetailNotifierProvider(transportationId).notifier);
    final success = await notifier.deliverTransportation(transportationId, userId);

    // Close loading dialog
    if (context.mounted) {
      Navigator.of(context).pop();
    }

    // Show result
    if (success && context.mounted) {
      _showSuccessSnackBar(
        context: context,
        message: 'Transportation delivered successfully',
      );
      return true;
    } else if (context.mounted) {
      final state = ref.read(transportationDetailNotifierProvider(transportationId));
      _showErrorSnackBar(
        context: context,
        message: state.errorMessage ?? 'Failed to confirm delivery',
      );
    }

    return false;
  }

  /// Cancel transportation
  static Future<bool> cancelTransportation(
    BuildContext context,
    WidgetRef ref,
    String transportationId,
    TransportationModel transportation,
  ) async {
    // Show confirmation dialog with reason input
    final result = await _showCancellationDialog(context, transportation);

    if (result == null) return false;

    final reason = result;

    // Show loading indicator
    if (context.mounted) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const _LoadingDialog(message: 'Cancelling...'),
      );
    }

    // Perform action
    final notifier = ref.read(transportationDetailNotifierProvider(transportationId).notifier);
    final success = await notifier.cancelTransportation(transportationId, reason);

    // Close loading dialog
    if (context.mounted) {
      Navigator.of(context).pop();
    }

    // Show result
    if (success && context.mounted) {
      _showSuccessSnackBar(
        context: context,
        message: 'Transportation cancelled',
      );
      return true;
    } else if (context.mounted) {
      final state = ref.read(transportationDetailNotifierProvider(transportationId));
      _showErrorSnackBar(
        context: context,
        message: state.errorMessage ?? 'Failed to cancel transportation',
      );
    }

    return false;
  }

  /// Delete transportation
  static Future<bool> deleteTransportation(
    BuildContext context,
    WidgetRef ref,
    String transportationId,
    TransportationModel transportation,
  ) async {
    // Warning based on status
    String warning;
    if (transportation.status == 'delivered') {
      warning = '⚠️ WARNING: This is a delivered transportation. Deleting it may affect your records and compliance.\n\n'
          'This action cannot be undone!';
    } else if (transportation.status == 'dispatched') {
      warning = 'This transportation is in transit. Deleting it will cancel the delivery.\n\n'
          'This action cannot be undone!';
    } else {
      warning = 'This action cannot be undone!';
    }

    // Show confirmation dialog
    final confirmed = await _showConfirmationDialog(
      context: context,
      title: 'Delete Transportation',
      content: 'Are you sure you want to delete ${transportation.transportationNumber}?\n\n'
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
    final notifier = ref.read(transportationDetailNotifierProvider(transportationId).notifier);
    final success = await notifier.deleteTransportation(transportationId);

    // Close loading dialog
    if (context.mounted) {
      Navigator.of(context).pop();
    }

    // Show result
    if (success && context.mounted) {
      _showSuccessSnackBar(
        context: context,
        message: 'Transportation deleted',
      );

      // Navigate back to list
      Navigator.of(context).pop();
      return true;
    } else if (context.mounted) {
      final state = ref.read(transportationDetailNotifierProvider(transportationId));
      _showErrorSnackBar(
        context: context,
        message: state.errorMessage ?? 'Failed to delete transportation',
      );
    }

    return false;
  }

  /// Navigate to edit form
  static void navigateToEdit(
    BuildContext context,
    String transportationId,
  ) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => TransportationFormScreen(transportationId: transportationId),
      ),
    );
  }

  /// Navigate to create form
  static void navigateToCreate(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const TransportationFormScreen(),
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

  static Future<String?> _showCancellationDialog(
    BuildContext context,
    TransportationModel transportation,
  ) async {
    final reasonController = TextEditingController();

    return showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        title: const Row(
          children: [
            Icon(Icons.cancel_outlined, color: ThemeConfig.warningColor),
            SizedBox(width: 12),
            Text('Cancel Transportation'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Transportation: ${transportation.transportationNumber}'),
            SizedBox(height: 8.h),
            const Text('Reason for cancellation (optional):'),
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
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Don\'t Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(reasonController.text),
            style: ElevatedButton.styleFrom(
              backgroundColor: ThemeConfig.warningColor,
              foregroundColor: Colors.white,
            ),
            child: const Text('Cancel Transportation'),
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
