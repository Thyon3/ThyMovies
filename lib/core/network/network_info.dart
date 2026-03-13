import 'package:dartz/dartz.dart';
import '../exceptions/failure.dart';
import 'network_connectivity.dart';

/// Network information interface
/// 
/// This abstract class defines the contract for checking
/// network connectivity status throughout the application
abstract class NetworkInfo {
  /// Check if device is connected to internet
  Future<bool> get isConnected;
  
  /// Stream of connectivity status changes
  Stream<NetworkStatus> get connectivityStream;
}

/// Implementation of NetworkInfo using ConnectivityPlus
class NetworkInfoImpl implements NetworkInfo {
  final NetworkConnectivityService _connectivityService;
  
  NetworkInfoImpl(this._connectivityService);
  
  @override
  Future<bool> get isConnected async {
    return _connectivityService.isConnected;
  }
  
  @override
  Stream<NetworkStatus> get connectivityStream {
    return _connectivityService.statusStream;
  }
  
  /// Check connectivity before making network requests
  /// Returns NetworkFailure if not connected
  Future<Either<Failure, void>> ensureConnected() async {
    if (!await isConnected) {
      return const Left(NetworkFailure('No internet connection'));
    }
    return const Right(null);
  }
}
