import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/auth/presentation/auth_state.dart';
import '../../../../core/config/theme_config.dart';
import '../../../../shared/models/auth_model.dart';
import '../../../../shared/models/profile_model.dart';
import '../providers/profile_state.dart';
import 'change_password_screen.dart';
import 'edit_profile_screen.dart';

/// Profile Screen
///
/// Displays user profile, organization context, permissions, and account actions.
class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(profileNotifierProvider.notifier).loadProfile());
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authStateProvider);
    final profileState = ref.watch(profileNotifierProvider);
    final authUser = authState.user;
    final profile = profileState.profile;
    final organization = authState.organization;
    final role = authState.role;
    final permissions = authState.permissions;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: RefreshIndicator(
        onRefresh: () => ref.read(profileNotifierProvider.notifier).loadProfile(),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.all(16.w),
          children: [
            if (profileState.isLoading && profile == null)
              const Padding(
                padding: EdgeInsets.only(top: 80),
                child: Center(child: CircularProgressIndicator()),
              )
            else ...[
              _buildProfileHeader(authUser, profile),
              SizedBox(height: 24.h),
              _buildSection(
                title: 'User Information',
                icon: Icons.person,
                children: [
                  if (authUser != null) ...[
                    _ProfileTile(
                      icon: Icons.badge_outlined,
                      label: 'User ID',
                      value: authUser.id,
                    ),
                    _ProfileTile(
                      icon: Icons.email_outlined,
                      label: 'Email',
                      value: profile?.email ?? authUser.email,
                    ),
                    _ProfileTile(
                      icon: Icons.phone_outlined,
                      label: 'Phone',
                      value: profile?.phone ?? '-',
                    ),
                    _ProfileTile(
                      icon: Icons.location_on_outlined,
                      label: 'Address',
                      value: profile?.address ?? '-',
                    ),
                    _ProfileTile(
                      icon: Icons.calendar_today_outlined,
                      label: 'Member Since',
                      value: profile != null ? _formatDate(profile.createdAt) : '-',
                    ),
                  ],
                ],
              ),
              SizedBox(height: 24.h),
              if (organization != null) ...[
                _buildSection(
                  title: 'Organization',
                  icon: Icons.business_outlined,
                  children: [
                    _ProfileTile(
                      icon: Icons.business,
                      label: 'Organization',
                      value: organization.name,
                    ),
                    _ProfileTile(
                      icon: Icons.tag_outlined,
                      label: 'Code',
                      value: organization.code,
                    ),
                  ],
                ),
                SizedBox(height: 24.h),
              ],
              if (role != null) ...[
                _buildSection(
                  title: 'Role & Permissions',
                  icon: Icons.security_outlined,
                  children: [
                    _ProfileTile(
                      icon: Icons.admin_panel_settings_outlined,
                      label: 'Role',
                      value: role.name,
                    ),
                    _ProfileTile(
                      icon: Icons.vpn_key_outlined,
                      label: 'Permissions',
                      value: '${permissions.length} granted',
                      subtitle: 'Tap to view all permissions',
                      onTap: () => _showPermissionsBottomSheet(context, permissions),
                    ),
                  ],
                ),
                SizedBox(height: 24.h),
              ],
              _buildSection(
                title: 'Actions',
                icon: Icons.settings_outlined,
                children: [
                  _ActionTile(
                    icon: Icons.edit_outlined,
                    title: 'Edit Profile',
                    subtitle: 'Update your information',
                    onTap: () => _navigateToEditProfile(context),
                    color: ThemeConfig.primaryColor,
                  ),
                  _ActionTile(
                    icon: Icons.lock_outline,
                    title: 'Change Password',
                    subtitle: 'Update your password',
                    onTap: () => _navigateToChangePassword(context),
                    color: ThemeConfig.secondaryColor,
                  ),
                  _ActionTile(
                    icon: Icons.logout,
                    title: 'Logout',
                    subtitle: 'Sign out from your account',
                    onTap: () => _showLogoutDialog(context),
                    color: ThemeConfig.errorColor,
                  ),
                ],
              ),
              SizedBox(height: 24.h),
              _buildSection(
                title: 'App Information',
                icon: Icons.info_outline,
                children: const [
                  _ProfileTile(
                    icon: Icons.smartphone_outlined,
                    label: 'Version',
                    value: '1.0.0',
                  ),
                ],
              ),
              if (profileState.errorMessage != null) ...[
                SizedBox(height: 24.h),
                Text(
                  profileState.errorMessage!,
                  style: ThemeConfig.bodySmall.copyWith(
                    color: ThemeConfig.errorColor,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
              SizedBox(height: 80.h),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader(User? authUser, ProfileResponse? profile) {
    final avatarUrl = profile?.avatar ?? authUser?.avatar;

    return Card(
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          children: [
            Stack(
              children: [
                CircleAvatar(
                  radius: 50.r,
                  backgroundColor: ThemeConfig.primaryColor.withValues(alpha: 0.1),
                  backgroundImage: avatarUrl != null ? NetworkImage(avatarUrl) : null,
                  child: avatarUrl == null
                      ? Icon(
                          Icons.person,
                          size: 50.sp,
                          color: ThemeConfig.primaryColor,
                        )
                      : null,
                ),
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: Material(
                    color: ThemeConfig.primaryColor,
                    borderRadius: BorderRadius.circular(20.r),
                    child: InkWell(
                      onTap: () => _showChangeAvatarDialog(context),
                      borderRadius: BorderRadius.circular(20.r),
                      child: SizedBox(
                        width: 36.w,
                        height: 36.w,
                        child: Icon(
                          Icons.camera_alt,
                          size: 18.sp,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            Text(
              profile?.name ?? authUser?.name ?? 'User',
              style: ThemeConfig.headline3,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 8.h),
            Text(
              profile?.email ?? authUser?.email ?? 'user@example.com',
              style: ThemeConfig.bodyMedium.copyWith(
                color: ThemeConfig.mediumGrayColor,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 20.sp, color: ThemeConfig.primaryColor),
            SizedBox(width: 8.w),
            Text(title, style: ThemeConfig.headline4),
          ],
        ),
        SizedBox(height: 12.h),
        Card(
          child: Column(children: children),
        ),
      ],
    );
  }

  String _formatDate(DateTime date) => '${date.day}/${date.month}/${date.year}';

  void _showPermissionsBottomSheet(BuildContext context, List<String> permissions) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.5,
        minChildSize: 0.3,
        maxChildSize: 0.8,
        expand: false,
        builder: (context, scrollController) => Padding(
          padding: EdgeInsets.all(24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Permissions', style: ThemeConfig.headline3),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              SizedBox(height: 24.h),
              Text(
                'You have ${permissions.length} permissions:',
                style: ThemeConfig.bodyMedium,
              ),
              SizedBox(height: 16.h),
              Expanded(
                child: ListView.builder(
                  controller: scrollController,
                  itemCount: permissions.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.symmetric(vertical: 4.h),
                      child: Row(
                        children: [
                          Icon(
                            Icons.check_circle,
                            size: 16.sp,
                            color: ThemeConfig.successColor,
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: Text(
                              permissions[index],
                              style: ThemeConfig.bodySmall,
                            ),
                          ),
                        ],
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

  void _showChangeAvatarDialog(BuildContext context) {
    final messenger = ScaffoldMessenger.of(context);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        title: const Text('Change Avatar'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('Choose from Gallery'),
              onTap: () {
                Navigator.of(context).pop();
                messenger.showSnackBar(
                  const SnackBar(content: Text('Image picker coming soon!')),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text('Take Photo'),
              onTap: () {
                Navigator.of(context).pop();
                messenger.showSnackBar(
                  const SnackBar(content: Text('Camera coming soon!')),
                );
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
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
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.of(dialogContext).pop();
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

  void _navigateToEditProfile(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const EditProfileScreen(),
      ),
    );
  }

  void _navigateToChangePassword(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const ChangePasswordScreen(),
      ),
    );
  }
}

class _ProfileTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final String? subtitle;
  final VoidCallback? onTap;

  const _ProfileTile({
    required this.icon,
    required this.label,
    required this.value,
    this.subtitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: ListTile(
        leading: Icon(icon, size: 20.sp, color: ThemeConfig.mediumGrayColor),
        title: Text(
          label,
          style: ThemeConfig.bodySmall.copyWith(
            color: ThemeConfig.mediumGrayColor,
          ),
        ),
        subtitle: subtitle != null
            ? Text(
                subtitle!,
                style: ThemeConfig.bodySmall.copyWith(
                  color: ThemeConfig.primaryColor,
                ),
              )
            : null,
        trailing: SizedBox(
          width: 180.w,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: Text(
                  value,
                  style: ThemeConfig.bodyMedium,
                  textAlign: TextAlign.right,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                ),
              ),
              if (onTap != null) ...[
                SizedBox(width: 8.w),
                Icon(
                  Icons.chevron_right,
                  size: 20.sp,
                  color: ThemeConfig.mediumGrayColor,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final Color color;

  const _ActionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r),
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          border: Border.all(color: ThemeConfig.dividerColor),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Row(
          children: [
            Container(
              width: 48.w,
              height: 48.w,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Icon(icon, color: color, size: 24.sp),
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: ThemeConfig.bodyLarge),
                  SizedBox(height: 4.h),
                  Text(
                    subtitle,
                    style: ThemeConfig.bodySmall.copyWith(
                      color: ThemeConfig.mediumGrayColor,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right,
              size: 20.sp,
              color: ThemeConfig.mediumGrayColor,
            ),
          ],
        ),
      ),
    );
  }
}
