import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Network Info Provider
final networkInfoProvider = Provider<NetworkInfo>((ref) {
  return NetworkInfo();
});

/// Network Information Service
///
/// Monitors network connectivity status and provides
/// a stream of connectivity changes
class NetworkInfo {
  final Connectivity _connectivity = Connectivity();

  /// Check if device is currently online
  Future<bool> get isConnected async {
    final result = await _connectivity.checkConnectivity();
    return result != ConnectivityResult.none;
  }

  /// Stream of connectivity changes
  /// Emits true when online, false when offline
  Stream<bool> get onConnectivityChanged {
    return _connectivity.onConnectivityChanged.map((result) {
      return result != ConnectivityResult.none;
    });
  }

  /// Get current connectivity status
  Future<ConnectivityResult> get connectivityStatus async {
    return _connectivity.checkConnectivity();
  }

  /// Check if connection is on WiFi
  Future<bool> get isWifi async {
    final result = await _connectivity.checkConnectivity();
    return result == ConnectivityResult.wifi;
  }

  /// Check if connection is on mobile data
  Future<bool> get isMobileData async {
    final result = await _connectivity.checkConnectivity();
    return result == ConnectivityResult.mobile;
  }
}
