import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Network connectivity status enum
enum NetworkStatus {
  connected,
  disconnected,
  connecting,
  unknown,
}

/// Network connectivity service for monitoring internet connection
/// 
/// This service provides real-time updates about network connectivity
/// and can be used throughout the app to handle offline scenarios
class NetworkConnectivityService {
  final Connectivity _connectivity = Connectivity();
  final StreamController<NetworkStatus> _statusController = 
      StreamController<NetworkStatus>.broadcast();
  
  NetworkStatus _currentStatus = NetworkStatus.unknown;
  
  /// Stream of network status changes
  Stream<NetworkStatus> get statusStream => _statusController.stream;
  
  /// Current network status
  NetworkStatus get currentStatus => _currentStatus;
  
  /// Check if device is currently connected to internet
  bool get isConnected => _currentStatus == NetworkStatus.connected;
  
  /// Initialize the connectivity service
  Future<void> initialize() async {
    // Get initial connectivity status
    await _checkConnectivity();
    
    // Listen for connectivity changes
    _connectivity.onConnectivityChanged.listen(_onConnectivityChanged);
  }
  
  /// Check current connectivity status
  Future<void> _checkConnectivity() async {
    try {
      final List<ConnectivityResult> results = await _connectivity.checkConnectivity();
      _updateStatus(results);
    } catch (e) {
      _currentStatus = NetworkStatus.unknown;
      _statusController.add(NetworkStatus.unknown);
    }
  }
  
  /// Handle connectivity changes
  void _onConnectivityChanged(List<ConnectivityResult> results) {
    _updateStatus(results);
  }
  
  /// Update network status based on connectivity results
  void _updateStatus(List<ConnectivityResult> results) {
    NetworkStatus newStatus;
    
    if (results.contains(ConnectivityResult.none)) {
      newStatus = NetworkStatus.disconnected;
    } else if (results.contains(ConnectivityResult.mobile) ||
               results.contains(ConnectivityResult.wifi) ||
               results.contains(ConnectivityResult.ethernet)) {
      newStatus = NetworkStatus.connected;
    } else {
      newStatus = NetworkStatus.unknown;
    }
    
    if (_currentStatus != newStatus) {
      _currentStatus = newStatus;
      _statusController.add(newStatus);
    }
  }
  
  /// Dispose the service
  void dispose() {
    _statusController.close();
  }
}

/// Riverpod provider for network connectivity service
final networkConnectivityProvider = Provider<NetworkConnectivityService>((ref) {
  final service = NetworkConnectivityService();
  
  // Initialize the service
  ref.onDispose(() => service.dispose());
  
  return service;
});

/// Riverpod provider for current network status
final networkStatusProvider = StreamProvider<NetworkStatus>((ref) {
  final service = ref.watch(networkConnectivityProvider);
  
  // Initialize the service if not already done
  service.initialize();
  
  return service.statusStream;
});

/// Riverpod provider for connectivity boolean
final isConnectedProvider = Provider<bool>((ref) {
  final status = ref.watch(networkStatusProvider);
  return status.when(
    data: (networkStatus) => networkStatus == NetworkStatus.connected,
    loading: () => true, // Assume connected during loading
    error: (_, __) => true, // Assume connected on error
  );
});
