import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:my_product/core/errors/exceptions.dart';
import 'package:my_product/core/errors/failures.dart';
import 'package:my_product/core/network/network_info.dart';
import 'package:my_product/data/auth/datasources/auth_local_data_source.dart';
import 'package:my_product/data/auth/datasources/auth_remote_data_source.dart';
import 'package:my_product/domain/auth/entities/auth_token.dart';
import 'package:my_product/domain/auth/entities/user.dart';
import 'package:my_product/domain/auth/repositories/auth_repository.dart';

/// Implementation of AuthRepository
@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(
    this._remoteDataSource,
    this._localDataSource,
    this._networkInfo,
  );

  final AuthRemoteDataSource _remoteDataSource;
  final AuthLocalDataSource _localDataSource;
  final NetworkInfo _networkInfo;

  @override
  Future<Either<Failure, (User, AuthToken)>> login({
    required String username,
    required String password,
  }) async {
    if (await _networkInfo.isConnected) {
      try {
        final (userModel, tokenModel) = await _remoteDataSource.login(
          username: username,
          password: password,
        );

        // Cache the token locally
        await _localDataSource.cacheToken(tokenModel);

        return Right((userModel, tokenModel));
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      } on AuthenticationException catch (e) {
        return Left(AuthenticationFailure(e.message));
      } on Exception catch (e) {
        return Left(ServerFailure('Unexpected error: $e'));
      }
    } else {
      return const Left(NetworkFailure('No internet connection'));
    }
  }

  @override
  Future<Either<Failure, AuthToken?>> getCachedToken() async {
    try {
      final tokenModel = await _localDataSource.getCachedToken();
      return Right(tokenModel);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } on Exception catch (e) {
      return Left(CacheFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> clearToken() async {
    try {
      await _localDataSource.clearToken();
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } on Exception catch (e) {
      return Left(CacheFailure('Unexpected error: $e'));
    }
  }
}
