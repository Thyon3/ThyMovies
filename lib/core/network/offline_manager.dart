import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'network_connectivity.dart';

/// Offline manager for handling offline scenarios
/// 
/// This service manages operations when the device is offline,
/// including queuing requests and syncing when back online
class OfflineManager {
  final NetworkConnectivityService _connectivityService;
  final List<OfflineOperation> _pendingOperations = [];
  final StreamController<List<OfflineOperation>> _operationsController = 
      StreamController<List<OfflineOperation>>.broadcast();
  
  OfflineManager(this._connectivityService) {
    // Listen for connectivity changes
    _connectivityService.statusStream.listen(_onConnectivityChanged);
  }
  
  /// Stream of pending operations
  Stream<List<OfflineOperation>> get pendingOperationsStream => 
      _operationsController.stream;
  
  /// Current pending operations
  List<OfflineOperation> get pendingOperations => List.unmodifiable(_pendingOperations);
  
  /// Add an operation to be executed when back online
  void addOperation(OfflineOperation operation) {
    _pendingOperations.add(operation);
    _operationsController.add(List.unmodifiable(_pendingOperations));
  }
  
  /// Remove a pending operation
  void removeOperation(OfflineOperation operation) {
    _pendingOperations.remove(operation);
    _operationsController.add(List.unmodifiable(_pendingOperations));
  }
  
  /// Clear all pending operations
  void clearOperations() {
    _pendingOperations.clear();
    _operationsController.add(List.unmodifiable(_pendingOperations));
  }
  
  /// Handle connectivity changes
  void _onConnectivityChanged(NetworkStatus status) {
    if (status == NetworkStatus.connected) {
      _executePendingOperations();
    }
  }
  
  /// Execute all pending operations when back online
  Future<void> _executePendingOperations() async {
    final operations = List<OfflineOperation>.from(_pendingOperations);
    
    for (final operation in operations) {
      try {
        await operation.execute();
        _pendingOperations.remove(operation);
      } catch (e) {
        // Keep operation if it fails
        continue;
      }
    }
    
    _operationsController.add(List.unmodifiable(_pendingOperations));
  }
  
  /// Dispose the manager
  void dispose() {
    _operationsController.close();
  }
}

/// Represents an operation that can be executed when back online
abstract class OfflineOperation {
  final String id;
  final DateTime createdAt;
  final int retryCount;
  final int maxRetries;
  
  OfflineOperation({
    required this.id,
    DateTime? createdAt,
    this.retryCount = 0,
    this.maxRetries = 3,
  }) : createdAt = createdAt ?? DateTime.now();
  
  /// Execute the operation
  Future<void> execute();
  
  /// Create a copy with updated retry count
  OfflineOperation copyWithRetry(int retryCount);
}

/// Riverpod provider for offline manager
final offlineManagerProvider = Provider<OfflineManager>((ref) {
  final connectivityService = ref.watch(networkConnectivityProvider);
  final manager = OfflineManager(connectivityService);
  
  ref.onDispose(() => manager.dispose());
  
  return manager;
});
