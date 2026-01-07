/// Base exception class for all app exceptions
abstract class AppException implements Exception {
  const AppException(this.message);
  final String message;
}

/// Exception thrown when server returns an error
class ServerException extends AppException {
  const ServerException(super.message);
}

/// Exception thrown when cache operations fail
class CacheException extends AppException {
  const CacheException(super.message);
}

/// Exception thrown when network operations fail
class NetworkException extends AppException {
  const NetworkException(super.message);
}

/// Exception thrown when authentication fails
class AuthenticationException extends AppException {
  const AuthenticationException(super.message);
}
