import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../config/theme_config.dart';

/// Splash Screen
///
/// Handles app bootstrap:
/// - Shows app logo
/// - Checks for existing authentication
/// - Auto-login if valid token exists
/// - Navigates to dashboard or login screen
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeConfig.primaryColor,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo
              Icon(
                Icons.delete_outline,
                size: 100.sp,
                color: Colors.white,
              ),
              SizedBox(height: 24.h),

              // App Name
              Text(
                'Waspro Mobile',
                style: ThemeConfig.headline1.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8.h),

              // Tagline
              Text(
                'Waste Management System',
                style: ThemeConfig.bodyLarge.copyWith(
                  color: Colors.white70,
                ),
              ),
              SizedBox(height: 48.h),

              // Loading Indicator
              const CircularProgressIndicator(
                color: Colors.white,
              ),
              SizedBox(height: 16.h),

              // Version/Loading Text
              Text(
                'Loading...',
                style: ThemeConfig.bodySmall.copyWith(
                  color: Colors.white54,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
