import 'package:dartz/dartz.dart';
import '../exceptions/failure.dart';

/// Base interface for all use cases in the application
/// 
/// This follows Clean Architecture principles where use cases
/// contain application-specific business rules
abstract class BaseUseCase<Type, Params> {
  /// Executes the use case with the given parameters
  /// Returns either a Failure or the expected Type
  Future<Either<Failure, Type>> call(Params params);
}

/// Empty parameters class for use cases that don't require parameters
class NoParams {
  @override
  bool operator ==(Object other) => other.runtimeType == runtimeType;
  
  @override
  int get hashCode => runtimeType.hashCode;
}
