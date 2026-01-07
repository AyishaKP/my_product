import 'package:dartz/dartz.dart';
import 'package:my_product/core/errors/failures.dart';
import 'package:my_product/domain/auth/entities/auth_token.dart';
import 'package:my_product/domain/auth/entities/user.dart';

/// Abstract repository for authentication operations
abstract class AuthRepository {
  /// Login with username and password
  /// Returns either a Failure or a tuple of User and AuthToken
  Future<Either<Failure, (User, AuthToken)>> login({
    required String username,
    required String password,
  });

  /// Get cached auth token
  Future<Either<Failure, AuthToken?>> getCachedToken();

  /// Clear cached auth token
  Future<Either<Failure, void>> clearToken();
}
