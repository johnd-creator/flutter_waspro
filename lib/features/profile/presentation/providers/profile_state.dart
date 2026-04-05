import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../shared/models/profile_model.dart';
import '../../domain/profile_repository.dart';

/// Profile State
class ProfileState {
  final bool isLoading;
  final bool isUpdating;
  final bool isChangingPassword;
  final ProfileResponse? profile;
  final String? errorMessage;
  final String? successMessage;

  const ProfileState({
    this.isLoading = false,
    this.isUpdating = false,
    this.isChangingPassword = false,
    this.profile,
    this.errorMessage,
    this.successMessage,
  });

  ProfileState copyWith({
    bool? isLoading,
    bool? isUpdating,
    bool? isChangingPassword,
    ProfileResponse? profile,
    String? errorMessage,
    String? successMessage,
  }) {
    return ProfileState(
      isLoading: isLoading ?? this.isLoading,
      isUpdating: isUpdating ?? this.isUpdating,
      isChangingPassword: isChangingPassword ?? this.isChangingPassword,
      profile: profile ?? this.profile,
      errorMessage: errorMessage,
      successMessage: successMessage,
    );
  }
}

/// Profile Notifier
class ProfileNotifier extends StateNotifier<ProfileState> {
  final ProfileRepository repository;

  ProfileNotifier(this.repository) : super(const ProfileState());

  /// Load user profile
  Future<void> loadProfile() async {
    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      final result = await repository.getProfile();

      result.fold(
        (failure) {
          state = state.copyWith(
            isLoading: false,
            errorMessage: failure.message,
          );
        },
        (profile) {
          state = state.copyWith(
            isLoading: false,
            profile: profile,
            errorMessage: null,
          );
        },
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      );
    }
  }

  /// Update user profile
  Future<bool> updateProfile(UpdateProfileRequest request) async {
    state = state.copyWith(isUpdating: true, errorMessage: null, successMessage: null);

    try {
      final result = await repository.updateProfile(request);

      return result.fold(
        (failure) {
          state = state.copyWith(
            isUpdating: false,
            errorMessage: failure.message,
          );
          return false;
        },
        (updatedProfile) {
          state = state.copyWith(
            isUpdating: false,
            profile: updatedProfile,
            successMessage: 'Profile updated successfully',
            errorMessage: null,
          );
          return true;
        },
      );
    } catch (e) {
      state = state.copyWith(
        isUpdating: false,
        errorMessage: e.toString(),
      );
      return false;
    }
  }

  /// Change password
  Future<bool> changePassword(ChangePasswordRequest request) async {
    state = state.copyWith(isChangingPassword: true, errorMessage: null, successMessage: null);

    try {
      final result = await repository.changePassword(request);

      return result.fold(
        (failure) {
          state = state.copyWith(
            isChangingPassword: false,
            errorMessage: failure.message,
          );
          return false;
        },
        (_) {
          state = state.copyWith(
            isChangingPassword: false,
            successMessage: 'Password changed successfully',
            errorMessage: null,
          );
          return true;
        },
      );
    } catch (e) {
      state = state.copyWith(
        isChangingPassword: false,
        errorMessage: e.toString(),
      );
      return false;
    }
  }

  /// Clear error
  void clearError() {
    if (state.errorMessage != null) {
      state = state.copyWith(errorMessage: null);
    }
  }

  /// Clear success message
  void clearSuccessMessage() {
    if (state.successMessage != null) {
      state = state.copyWith(successMessage: null);
    }
  }
}

// ============================================================================
// PROVIDERS
// ============================================================================

/// Profile Notifier Provider
final profileNotifierProvider =
    StateNotifierProvider<ProfileNotifier, ProfileState>((ref) {
  final repository = ref.watch(profileRepositoryProvider);
  return ProfileNotifier(repository);
});

/// Profile Provider
final profileProvider = Provider<ProfileResponse?>((ref) {
  final state = ref.watch(profileNotifierProvider);
  return state.profile;
});

/// Is Loading Provider
final isProfileLoadingProvider = Provider<bool>((ref) {
  final state = ref.watch(profileNotifierProvider);
  return state.isLoading;
});

/// Is Updating Provider
final isProfileUpdatingProvider = Provider<bool>((ref) {
  final state = ref.watch(profileNotifierProvider);
  return state.isUpdating;
});

/// Is Changing Password Provider
final isChangingPasswordProvider = Provider<bool>((ref) {
  final state = ref.watch(profileNotifierProvider);
  return state.isChangingPassword;
});

/// Error Message Provider
final profileErrorProvider = Provider<String?>((ref) {
  final state = ref.watch(profileNotifierProvider);
  return state.errorMessage;
});

/// Success Message Provider
final profileSuccessProvider = Provider<String?>((ref) {
  final state = ref.watch(profileNotifierProvider);
  return state.successMessage;
});
