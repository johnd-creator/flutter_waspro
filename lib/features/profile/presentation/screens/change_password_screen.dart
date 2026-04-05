import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/config/theme_config.dart';
import '../../../../shared/models/profile_model.dart';
import '../providers/profile_state.dart';

/// Change Password Screen
///
/// Form for changing user password
/// Includes current password verification and new password confirmation
class ChangePasswordScreen extends ConsumerStatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  ConsumerState<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends ConsumerState<ChangePasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _currentPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _obscureCurrentPassword = true;
  bool _obscureNewPassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final profileState = ref.watch(profileNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Change Password'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: EdgeInsets.all(16.w),
          children: [
            // Info card
            _buildInfoCard(),

            SizedBox(height: 24.h),

            // Current password field
            _buildCurrentPasswordField(),

            SizedBox(height: 16.h),

            // New password field
            _buildNewPasswordField(),

            SizedBox(height: 16.h),

            // Confirm password field
            _buildConfirmPasswordField(),

            SizedBox(height: 16.h),

            // Password requirements
            _buildPasswordRequirements(),

            SizedBox(height: 24.h),

            // Change password button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: profileState.isChangingPassword
                    ? null
                    : () => _changePassword(context, ref),
                style: ElevatedButton.styleFrom(
                  backgroundColor: ThemeConfig.secondaryColor,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                ),
                child: profileState.isChangingPassword
                    ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Text('Change Password'),
              ),
            ),

            SizedBox(height: 80.h), // Bottom padding
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard() {
    return Card(
      color: ThemeConfig.warningColor.withValues(alpha: 0.1),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Row(
          children: [
            Icon(
              Icons.security,
              color: ThemeConfig.warningColor,
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Text(
                'For your security, please enter your current password to continue',
                style: ThemeConfig.bodyMedium.copyWith(
                  color: ThemeConfig.warningColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCurrentPasswordField() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Current Password',
              style: ThemeConfig.bodyMedium.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 12.h),
            TextFormField(
              controller: _currentPasswordController,
              obscureText: _obscureCurrentPassword,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 12.w,
                  vertical: 12.h,
                ),
                hintText: 'Enter your current password',
                prefixIcon: const Icon(Icons.lock),
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscureCurrentPassword ? Icons.visibility_off : Icons.visibility,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscureCurrentPassword = !_obscureCurrentPassword;
                    });
                  },
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your current password';
                }
                return null;
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNewPasswordField() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'New Password',
              style: ThemeConfig.bodyMedium.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 12.h),
            TextFormField(
              controller: _newPasswordController,
              obscureText: _obscureNewPassword,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 12.w,
                  vertical: 12.h,
                ),
                hintText: 'Enter your new password',
                prefixIcon: const Icon(Icons.lock_outline),
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscureNewPassword ? Icons.visibility_off : Icons.visibility,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscureNewPassword = !_obscureNewPassword;
                    });
                  },
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your new password';
                }
                if (value.length < 8) {
                  return 'Password must be at least 8 characters';
                }
                return null;
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildConfirmPasswordField() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Confirm New Password',
              style: ThemeConfig.bodyMedium.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 12.h),
            TextFormField(
              controller: _confirmPasswordController,
              obscureText: _obscureConfirmPassword,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 12.w,
                  vertical: 12.h,
                ),
                hintText: 'Confirm your new password',
                prefixIcon: const Icon(Icons.lock_outline),
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscureConfirmPassword ? Icons.visibility_off : Icons.visibility,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscureConfirmPassword = !_obscureConfirmPassword;
                    });
                  },
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please confirm your new password';
                }
                if (value != _newPasswordController.text) {
                  return 'Passwords do not match';
                }
                return null;
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPasswordRequirements() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Password Requirements:',
              style: ThemeConfig.bodyMedium.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 12.h),
            _buildRequirementItem(
              icon: Icons.check_circle,
              label: 'At least 8 characters',
              satisfied: _newPasswordController.text.length >= 8,
            ),
            _buildRequirementItem(
              icon: Icons.check_circle,
              label: 'Contains uppercase and lowercase letters',
              satisfied: _hasUppercaseAndLowercase(_newPasswordController.text),
            ),
            _buildRequirementItem(
              icon: Icons.check_circle,
              label: 'Contains at least one number',
              satisfied: _hasNumber(_newPasswordController.text),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRequirementItem({
    required IconData icon,
    required String label,
    required bool satisfied,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        children: [
          Icon(
            icon,
            size: 16.sp,
            color: satisfied
                ? ThemeConfig.successColor
                : ThemeConfig.mediumGrayColor,
          ),
          SizedBox(width: 8.w),
          Expanded(
            child: Text(
              label,
              style: ThemeConfig.bodySmall.copyWith(
                color: ThemeConfig.darkGrayColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  bool _hasUppercaseAndLowercase(String password) {
    return password.contains(RegExp(r'[A-Z]')) && password.contains(RegExp(r'[a-z]'));
  }

  bool _hasNumber(String password) {
    return password.contains(RegExp(r'[0-9]'));
  }

  Future<void> _changePassword(BuildContext context, WidgetRef ref) async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);

    final request = ChangePasswordRequest(
      currentPassword: _currentPasswordController.text,
      newPassword: _newPasswordController.text,
      newPasswordConfirmation: _confirmPasswordController.text,
    );

    final success = await ref.read(profileNotifierProvider.notifier).changePassword(request);

    if (success && mounted) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(ref.read(profileSuccessProvider) ?? 'Password changed successfully'),
          backgroundColor: ThemeConfig.successColor,
        ),
      );

      _currentPasswordController.clear();
      _newPasswordController.clear();
      _confirmPasswordController.clear();
      navigator.pop();
      ref.read(profileNotifierProvider.notifier).clearSuccessMessage();
    } else if (mounted && ref.read(profileErrorProvider) != null) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(ref.read(profileErrorProvider)!),
          backgroundColor: ThemeConfig.errorColor,
          action: SnackBarAction(
            label: 'Dismiss',
            textColor: Colors.white,
            onPressed: () {},
          ),
        ),
      );
    }
  }
}
