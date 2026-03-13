/// Custom exception classes for better error handling
/// 
/// These exceptions are used internally and then converted
/// to Failure objects for the UI layer

/// Base application exception
abstract class AppException implements Exception {
  final String message;
  final String? code;
  
  const AppException(this.message, {this.code});
  
  @override
  String toString() => 'AppException{message: $message, code: $code}';
}

/// Network connectivity exceptions
class NetworkException extends AppException {
  const NetworkException(String message, {String? code}) : super(message, code: code);
}

/// Timeout exceptions
class TimeoutException extends AppException {
  final Duration timeout;
  
  const TimeoutException(String message, this.timeout, {String? code}) 
      : super(message, code: code);
}

/// Parsing exceptions
class ParseException extends AppException {
  const ParseException(String message, {String? code}) : super(message, code: code);
}

/// Authentication exceptions
class AuthenticationException extends AppException {
  const AuthenticationException(String message, {String? code}) 
      : super(message, code: code);
}

/// Authorization exceptions
class AuthorizationException extends AppException {
  const AuthorizationException(String message, {String? code}) 
      : super(message, code: code);
}

/// Validation exceptions
class ValidationException extends AppException {
  final Map<String, String>? fieldErrors;
  
  const ValidationException(String message, {this.fieldErrors, String? code}) 
      : super(message, code: code);
}

/// Cache exceptions
class CacheException extends AppException {
  const CacheException(String message, {String? code}) : super(message, code: code);
}

/// Server exceptions
class ServerException extends AppException {
  final int? statusCode;
  
  const ServerException(String message, {this.statusCode, String? code}) 
      : super(message, code: code);
}
