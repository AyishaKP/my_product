import 'package:equatable/equatable.dart';
import 'package:my_product/domain/auth/entities/auth_token.dart';
import 'package:my_product/domain/auth/entities/user.dart';

/// Base state for login
abstract class LoginState extends Equatable {
  const LoginState();

  @override
  List<Object?> get props => [];
}

/// Initial state
class LoginInitial extends LoginState {
  const LoginInitial();
}

/// Loading state
class LoginLoading extends LoginState {
  const LoginLoading();
}

/// Success state with user and token
class LoginSuccess extends LoginState {
  const LoginSuccess(this.user, this.token);

  final User user;
  final AuthToken token;

  @override
  List<Object?> get props => [user, token];
}

/// Failure state with error message
class LoginFailure extends LoginState {
  const LoginFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
