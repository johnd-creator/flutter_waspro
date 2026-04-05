import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../shared/models/auth_model.dart';
import '../infrastructure/auth_repository.dart';

/// Authentication State
enum AuthStatus {
  initial,
  loading,
  authenticated,
  unauthenticated,
  error,
}

class AuthState {
  final AuthStatus status;
  final User? user;
  final Organization? organization;
  final Role? role;
  final List<String> permissions;
  final String? errorMessage;

  const AuthState({
    this.status = AuthStatus.initial,
    this.user,
    this.organization,
    this.role,
    this.permissions = const [],
    this.errorMessage,
  });

  AuthState copyWith({
    AuthStatus? status,
    User? user,
    Organization? organization,
    Role? role,
    List<String>? permissions,
    String? errorMessage,
  }) {
    return AuthState(
      status: status ?? this.status,
      user: user ?? this.user,
      organization: organization ?? this.organization,
      role: role ?? this.role,
      permissions: permissions ?? this.permissions,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  bool get isAuthenticated => status == AuthStatus.authenticated;
  bool get isLoading => status == AuthStatus.loading;
  bool get hasError => status == AuthStatus.error;

  /// Check if user has specific permission
  bool hasPermission(String permission) {
    return permissions.contains(permission);
  }

  /// Check if user has any of the specified permissions
  bool hasAnyPermission(List<String> requiredPermissions) {
    return requiredPermissions.any((perm) => permissions.contains(perm));
  }

  /// Check if user has all specified permissions
  bool hasAllPermissions(List<String> requiredPermissions) {
    return requiredPermissions.every((perm) => permissions.contains(perm));
  }
}

/// Auth State Notifier
class AuthNotifier extends StateNotifier<AuthState> {
  final AuthRepository authRepository;

  AuthNotifier(this.authRepository) : super(const AuthState()) {
    initialize();
  }

  /// Initialize auth state
  ///
  /// Check if user is already logged in
  Future<void> initialize() async {
    state = const AuthState(status: AuthStatus.loading);

    try {
      final isLoggedIn = await authRepository.isLoggedIn();

      if (!isLoggedIn) {
        state = const AuthState(status: AuthStatus.unauthenticated);
        return;
      }

      // User is logged in, fetch current user context
      final result = await authRepository.getCurrentUser();

      result.fold(
        (failure) {
          // Token might be expired, clear and show unauthenticated
          state = const AuthState(
            status: AuthStatus.unauthenticated,
            errorMessage: 'Session expired. Please login again.',
          );
          authRepository.forceLogout();
        },
        (meResponse) {
          state = AuthState(
            status: AuthStatus.authenticated,
            user: meResponse.user,
            organization: meResponse.organization,
            role: meResponse.role,
            permissions: meResponse.permissions,
          );
        },
      );
    } catch (e) {
      state = AuthState(
        status: AuthStatus.unauthenticated,
        errorMessage: e.toString(),
      );
    }
  }

  /// Login with email and password
  Future<bool> login({
    required String email,
    required String password,
  }) async {
    state = const AuthState(status: AuthStatus.loading);

    // Validate input
    final validationError = authRepository.validateLoginInput(
      email: email,
      password: password,
    );

    if (validationError != null) {
      state = AuthState(
        status: AuthStatus.error,
        errorMessage: validationError,
      );
      return false;
    }

    // Attempt login
    final result = await authRepository.login(
      email: email,
      password: password,
    );

    return result.fold(
      (failure) {
        state = AuthState(
          status: AuthStatus.error,
          errorMessage: failure.message,
        );
        return false;
      },
      (loginResponse) {
        state = AuthState(
          status: AuthStatus.authenticated,
          user: loginResponse.context.user,
          organization: loginResponse.context.organization,
          role: loginResponse.context.role,
          permissions: loginResponse.context.permissions,
        );
        return true;
      },
    );
  }

  /// Logout current user
  Future<void> logout() async {
    state = const AuthState(status: AuthStatus.loading);

    // Try to call logout API, but force logout even if it fails
    final result = await authRepository.logout();

    // Regardless of API result, clear local state
    await authRepository.forceLogout();

    result.fold(
      (failure) {
        // Still show unauthenticated even if API call failed
        state = const AuthState(status: AuthStatus.unauthenticated);
      },
      (message) {
        state = const AuthState(status: AuthStatus.unauthenticated);
      },
    );
  }

  /// Force logout (without API call)
  Future<void> forceLogout() async {
    await authRepository.forceLogout();
    state = const AuthState(status: AuthStatus.unauthenticated);
  }

  /// Refresh user context
  Future<void> refreshUserContext() async {
    // Only refresh if already authenticated
    if (!state.isAuthenticated) return;

    final result = await authRepository.getCurrentUser();

    result.fold(
      (failure) {
        // Keep existing authenticated state when refresh fails.
      },
      (meResponse) {
        state = state.copyWith(
          user: meResponse.user,
          organization: meResponse.organization,
          role: meResponse.role,
          permissions: meResponse.permissions,
        );
      },
    );
  }

  /// Clear error message
  void clearError() {
    if (state.hasError) {
      state = state.copyWith(errorMessage: null);
    }
  }
}

/// Auth State Provider
final authStateProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  final authRepository = ref.watch(authRepositoryProvider);
  return AuthNotifier(authRepository);
});

/// Convenient providers to access specific auth state

/// Current user provider
final currentUserProvider = Provider<User?>((ref) {
  return ref.watch(authStateProvider).user;
});

/// Current organization provider
final currentOrganizationProvider = Provider<Organization?>((ref) {
  return ref.watch(authStateProvider).organization;
});

/// Current role provider
final currentRoleProvider = Provider<Role?>((ref) {
  return ref.watch(authStateProvider).role;
});

/// Permissions provider
final permissionsProvider = Provider<List<String>>((ref) {
  return ref.watch(authStateProvider).permissions;
});

/// Is authenticated provider
final isAuthenticatedProvider = Provider<bool>((ref) {
  return ref.watch(authStateProvider).isAuthenticated;
});

/// Is loading provider
final isLoadingProvider = Provider<bool>((ref) {
  return ref.watch(authStateProvider).isLoading;
});

/// Auth status provider
final authStatusProvider = Provider<AuthStatus>((ref) {
  return ref.watch(authStateProvider).status;
});

/// Error message provider
final authErrorProvider = Provider<String?>((ref) {
  return ref.watch(authStateProvider).errorMessage;
});

/// Permission checker helper
/// Usage: ref.watch(hasPermissionProvider('waste_records.create'))
final hasPermissionProvider = Provider.family<bool, String>((ref, permission) {
  final permissions = ref.watch(permissionsProvider);
  return permissions.contains(permission);
});

/// Multiple permissions checker (any)
/// Usage: ref.watch(hasAnyPermissionProvider(['perm1', 'perm2']))
final hasAnyPermissionProvider = Provider.family<bool, List<String>>((ref, permissions) {
  final userPermissions = ref.watch(permissionsProvider);
  return permissions.any((perm) => userPermissions.contains(perm));
});

/// Multiple permissions checker (all)
/// Usage: ref.watch(hasAllPermissionsProvider(['perm1', 'perm2']))
final hasAllPermissionsProvider = Provider.family<bool, List<String>>((ref, permissions) {
  final userPermissions = ref.watch(permissionsProvider);
  return permissions.every((perm) => userPermissions.contains(perm));
});
