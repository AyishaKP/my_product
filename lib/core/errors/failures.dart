import 'package:equatable/equatable.dart';

/// Base failure class for all app failures
abstract class Failure extends Equatable {
  const Failure(this.message);
  final String message;

  @override
  List<Object> get props => [message];
}

/// Failure when server returns an error
class ServerFailure extends Failure {
  const ServerFailure(super.message);
}

/// Failure when cache operations fail
class CacheFailure extends Failure {
  const CacheFailure(super.message);
}

/// Failure when network operations fail
class NetworkFailure extends Failure {
  const NetworkFailure(super.message);
}

/// Failure when authentication fails
class AuthenticationFailure extends Failure {
  const AuthenticationFailure(super.message);
}
