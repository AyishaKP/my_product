import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:my_product/domain/auth/usecases/login_usecase.dart';
import 'package:my_product/presentation/auth/cubit/login_state.dart';

/// Cubit for managing login state
@injectable
class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this._loginUseCase) : super(const LoginInitial());

  final LoginUseCase _loginUseCase;

  /// Login with username and password
  Future<void> login({
    required String username,
    required String password,
  }) async {
    emit(const LoginLoading());

    final result = await _loginUseCase(
      username: username,
      password: password,
    );

    result.fold(
      (failure) => emit(LoginFailure(failure.message)),
      (data) {
        final (user, token) = data;
        emit(LoginSuccess(user, token));
      },
    );
  }

  /// Reset to initial state
  void reset() {
    emit(const LoginInitial());
  }
}
