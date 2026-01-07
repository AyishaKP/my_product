import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:my_product/core/errors/failures.dart';
import 'package:my_product/domain/auth/entities/auth_token.dart';
import 'package:my_product/domain/auth/entities/user.dart';
import 'package:my_product/domain/auth/repositories/auth_repository.dart';

/// Use case for user login
@injectable
class LoginUseCase {
  LoginUseCase(this._repository);

  final AuthRepository _repository;

  /// Execute login with username and password
  Future<Either<Failure, (User, AuthToken)>> call({
    required String username,
    required String password,
  }) {
    return _repository.login(
      username: username,
      password: password,
    );
  }
}
