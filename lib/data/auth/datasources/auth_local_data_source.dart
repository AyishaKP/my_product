import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';
import 'package:my_product/core/errors/exceptions.dart';
import 'package:my_product/data/auth/models/auth_token_model.dart';

/// Abstract class for local data source
abstract class AuthLocalDataSource {
  Future<void> cacheToken(AuthTokenModel token);
  Future<AuthTokenModel?> getCachedToken();
  Future<void> clearToken();
}

/// Implementation of local data source using secure storage
@LazySingleton(as: AuthLocalDataSource)
class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  AuthLocalDataSourceImpl(this._storage);

  final FlutterSecureStorage _storage;
  static const String _tokenKey = 'auth_token';
  static const String _refreshTokenKey = 'auth_refresh_token';
  static const String _expiresAtKey = 'auth_expires_at';

  @override
  Future<void> cacheToken(AuthTokenModel token) async {
    try {
      await _storage.write(key: _tokenKey, value: token.token);
      if (token.refreshToken != null) {
        await _storage.write(key: _refreshTokenKey, value: token.refreshToken);
      }
      if (token.expiresAt != null) {
        await _storage.write(
          key: _expiresAtKey,
          value: token.expiresAt!.toIso8601String(),
        );
      }
    } catch (e) {
      throw CacheException('Failed to cache token: $e');
    }
  }

  @override
  Future<AuthTokenModel?> getCachedToken() async {
    try {
      final token = await _storage.read(key: _tokenKey);
      if (token == null) {
        return null;
      }

      final refreshToken = await _storage.read(key: _refreshTokenKey);
      final expiresAtString = await _storage.read(key: _expiresAtKey);
      final expiresAt = expiresAtString != null
          ? DateTime.parse(expiresAtString)
          : null;

      return AuthTokenModel(
        token: token,
        refreshToken: refreshToken,
        expiresAt: expiresAt,
      );
    } catch (e) {
      throw CacheException('Failed to get cached token: $e');
    }
  }

  @override
  Future<void> clearToken() async {
    try {
      await _storage.delete(key: _tokenKey);
      await _storage.delete(key: _refreshTokenKey);
      await _storage.delete(key: _expiresAtKey);
    } catch (e) {
      throw CacheException('Failed to clear token: $e');
    }
  }
}
