import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Secure Storage Provider
final secureStorageProvider = Provider<SecureStorageService>((ref) {
  return SecureStorageService();
});

/// Secure Storage Service
///
/// Handles secure storage of sensitive data like tokens
/// Uses flutter_secure_storage which encrypts data on device
class SecureStorageService {
  final FlutterSecureStorage _storage = const FlutterSecureStorage(
    aOptions: AndroidOptions(
      encryptedSharedPreferences: true,
    ),
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock,
    ),
  );

  // ============================================================================
  // TOKEN MANAGEMENT
  // ============================================================================

  /// Save access token
  Future<void> saveAccessToken(String token) async {
    try {
      await _storage.write(key: 'access_token', value: token);
      if (kDebugMode) {
        print('SecureStorage: Access token saved');
      }
    } catch (e) {
      if (kDebugMode) {
        print('SecureStorage: Error saving access token - $e');
      }
      rethrow;
    }
  }

  /// Get access token
  Future<String?> getAccessToken() async {
    try {
      return await _storage.read(key: 'access_token');
    } catch (e) {
      if (kDebugMode) {
        print('SecureStorage: Error reading access token - $e');
      }
      return null;
    }
  }

  /// Clear access token
  Future<void> clearAccessToken() async {
    try {
      await _storage.delete(key: 'access_token');
      if (kDebugMode) {
        print('SecureStorage: Access token cleared');
      }
    } catch (e) {
      if (kDebugMode) {
        print('SecureStorage: Error clearing access token - $e');
      }
    }
  }

  /// Save refresh token (if available)
  Future<void> saveRefreshToken(String token) async {
    try {
      await _storage.write(key: 'refresh_token', value: token);
      if (kDebugMode) {
        print('SecureStorage: Refresh token saved');
      }
    } catch (e) {
      if (kDebugMode) {
        print('SecureStorage: Error saving refresh token - $e');
      }
      rethrow;
    }
  }

  /// Get refresh token
  Future<String?> getRefreshToken() async {
    try {
      return await _storage.read(key: 'refresh_token');
    } catch (e) {
      if (kDebugMode) {
        print('SecureStorage: Error reading refresh token - $e');
      }
      return null;
    }
  }

  /// Clear refresh token
  Future<void> clearRefreshToken() async {
    try {
      await _storage.delete(key: 'refresh_token');
      if (kDebugMode) {
        print('SecureStorage: Refresh token cleared');
      }
    } catch (e) {
      if (kDebugMode) {
        print('SecureStorage: Error clearing refresh token - $e');
      }
    }
  }

  /// Clear all tokens
  Future<void> clearTokens() async {
    try {
      await clearAccessToken();
      await clearRefreshToken();
      if (kDebugMode) {
        print('SecureStorage: All tokens cleared');
      }
    } catch (e) {
      if (kDebugMode) {
        print('SecureStorage: Error clearing tokens - $e');
      }
    }
  }

  /// Check if user has valid token
  Future<bool> hasValidToken() async {
    final token = await getAccessToken();
    return token != null && token.isNotEmpty;
  }

  // ============================================================================
  // USER DATA (Non-sensitive, can be stored securely too)
  // ============================================================================

  /// Save user ID
  Future<void> saveUserId(String userId) async {
    try {
      await _storage.write(key: 'user_id', value: userId);
    } catch (e) {
      if (kDebugMode) {
        print('SecureStorage: Error saving user ID - $e');
      }
    }
  }

  /// Get user ID
  Future<String?> getUserId() async {
    try {
      return await _storage.read(key: 'user_id');
    } catch (e) {
      if (kDebugMode) {
        print('SecureStorage: Error reading user ID - $e');
      }
      return null;
    }
  }

  /// Clear user ID
  Future<void> clearUserId() async {
    try {
      await _storage.delete(key: 'user_id');
    } catch (e) {
      if (kDebugMode) {
        print('SecureStorage: Error clearing user ID - $e');
      }
    }
  }

  // ============================================================================
  // UTILITY METHODS
  // ============================================================================

  /// Clear all stored data
  Future<void> clearAll() async {
    try {
      await _storage.deleteAll();
      if (kDebugMode) {
        print('SecureStorage: All data cleared');
      }
    } catch (e) {
      if (kDebugMode) {
        print('SecureStorage: Error clearing all data - $e');
      }
    }
  }

  /// Check if storage contains key
  Future<bool> containsKey(String key) async {
    try {
      return await _storage.containsKey(key: key);
    } catch (e) {
      if (kDebugMode) {
        print('SecureStorage: Error checking key - $e');
      }
      return false;
    }
  }

  /// Read value by key
  Future<String?> read(String key) async {
    try {
      return await _storage.read(key: key);
    } catch (e) {
      if (kDebugMode) {
        print('SecureStorage: Error reading value - $e');
      }
      return null;
    }
  }

  /// Write value by key
  Future<void> write(String key, String value) async {
    try {
      await _storage.write(key: key, value: value);
    } catch (e) {
      if (kDebugMode) {
        print('SecureStorage: Error writing value - $e');
      }
      rethrow;
    }
  }

  /// Delete value by key
  Future<void> delete(String key) async {
    try {
      await _storage.delete(key: key);
    } catch (e) {
      if (kDebugMode) {
        print('SecureStorage: Error deleting value - $e');
      }
    }
  }
}
