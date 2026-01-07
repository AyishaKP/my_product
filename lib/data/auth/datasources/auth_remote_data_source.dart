import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:my_product/core/errors/exceptions.dart';
import 'package:my_product/data/auth/models/auth_token_model.dart';
import 'package:my_product/data/auth/models/user_model.dart';
import 'package:my_product/data/core/api_client.dart';

/// Abstract class for remote data source
abstract class AuthRemoteDataSource {
  Future<(UserModel, AuthTokenModel)> login({
    required String username,
    required String password,
  });
}

/// Implementation of remote data source
@LazySingleton(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  AuthRemoteDataSourceImpl(this._apiClient);

  final ApiClient _apiClient;

  @override
  Future<(UserModel, AuthTokenModel)> login({
    required String username,
    required String password,
  }) async {
    try {
      final response = await _apiClient.login(
        username: username,
        password: password,
      );

      final responseData = response.data as Map<String, dynamic>;
      if (response.statusCode == 200 && responseData['success'] == true) {
        final data = responseData['data'] as Map<String, dynamic>;
        final userData = data['user'] as Map<String, dynamic>;
        final tokenData = data['token'] as Map<String, dynamic>;

        final user = UserModel(
          id: (userData['id'] as Object).toString(),
          username: userData['username'] as String,
          email: userData['email'] as String,
        );

        final expiresAt = tokenData['expiresIn'] != null
            ? DateTime.now().add(
                Duration(seconds: tokenData['expiresIn'] as int),
              )
            : null;

        final token = AuthTokenModel(
          token: tokenData['accessToken'] as String,
          refreshToken: tokenData['refreshToken'] as String?,
          expiresAt: expiresAt,
        );

        return (user, token);
      } else {
        final errorMessage = responseData['message'] as String?;
        throw ServerException(
          'Login failed: ${errorMessage ?? 'Unknown error'}',
        );
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        throw const AuthenticationException('Invalid credentials');
      }
      throw ServerException('Server error: ${e.message}');
    } catch (e) {
      if (e is AuthenticationException || e is ServerException) {
        rethrow;
      }
      throw ServerException('Unexpected error: $e');
    }
  }
}
