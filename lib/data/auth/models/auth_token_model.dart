import 'package:json_annotation/json_annotation.dart';
import 'package:my_product/domain/auth/entities/auth_token.dart';

part 'auth_token_model.g.dart';

/// AuthToken model extending AuthToken entity with JSON serialization
@JsonSerializable()
class AuthTokenModel extends AuthToken {
  const AuthTokenModel({
    required super.token,
    super.refreshToken,
    super.expiresAt,
  });

  factory AuthTokenModel.fromEntity(AuthToken token) {
    return AuthTokenModel(
      token: token.token,
      refreshToken: token.refreshToken,
      expiresAt: token.expiresAt,
    );
  }

  factory AuthTokenModel.fromJson(Map<String, dynamic> json) =>
      _$AuthTokenModelFromJson(json);

  Map<String, dynamic> toJson() => _$AuthTokenModelToJson(this);
}
