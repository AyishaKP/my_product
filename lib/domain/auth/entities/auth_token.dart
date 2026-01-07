import 'package:equatable/equatable.dart';

/// AuthToken entity representing authentication tokens
class AuthToken extends Equatable {
  const AuthToken({
    required this.token,
    this.refreshToken,
    this.expiresAt,
  });

  final String token;
  final String? refreshToken;
  final DateTime? expiresAt;

  @override
  List<Object?> get props => [token, refreshToken, expiresAt];
}
