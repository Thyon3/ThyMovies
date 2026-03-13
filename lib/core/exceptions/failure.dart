/// Base class for all failures in the application
/// 
/// Using Either<Failure, T> pattern for error handling
/// instead of throwing exceptions
abstract class Failure {
  /// Error message describing what went wrong
  final String message;
  
  /// Optional error code for categorization
  final String? code;
  
  const Failure(this.message, {this.code});
  
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Failure &&
          runtimeType == other.runtimeType &&
          message == other.message &&
          code == other.code;
  
  @override
  int get hashCode => message.hashCode ^ code.hashCode;
  
  @override
  String toString() => 'Failure{message: $message, code: $code}';
}

/// Network-related failures
class NetworkFailure extends Failure {
  const NetworkFailure(String message, {String? code}) : super(message, code: code);
}

/// Server-related failures (HTTP errors)
class ServerFailure extends Failure {
  final int? statusCode;
  
  const ServerFailure(String message, {this.statusCode, String? code}) 
      : super(message, code: code);
}

/// Cache-related failures
class CacheFailure extends Failure {
  const CacheFailure(String message, {String? code}) : super(message, code: code);
}

/// Validation failures
class ValidationFailure extends Failure {
  final Map<String, String>? fieldErrors;
  
  const ValidationFailure(String message, {this.fieldErrors, String? code}) 
      : super(message, code: code);
}

/// Authentication/Authorization failures
class AuthFailure extends Failure {
  const AuthFailure(String message, {String? code}) : super(message, code: code);
}

/// General unexpected failures
class UnexpectedFailure extends Failure {
  const UnexpectedFailure(String message, {String? code}) : super(message, code: code);
}
