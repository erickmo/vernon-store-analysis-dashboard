import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/logger.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';
import 'auth_state.dart';

/// Cubit untuk auth.
class AuthCubit extends Cubit<AuthState> {
  final LoginUseCase _loginUseCase;
  final LogoutUseCase _logoutUseCase;

  AuthCubit(this._loginUseCase, this._logoutUseCase) : super(const AuthInitial());

  /// Login dengan username dan password.
  Future<void> login(String username, String password) async {
    emit(const AuthLoading());

    final result = await _loginUseCase(
      username: username,
      password: password,
    );

    result.fold(
      (failure) {
        appLogger.e('Login failed: ${failure.message}');
        emit(AuthFailure(failure.message));
      },
      (user) {
        appLogger.i('Login success: ${user.username}');
        emit(AuthSuccess(user));
      },
    );
  }

  /// Logout user.
  Future<void> logout() async {
    final result = await _logoutUseCase();

    result.fold(
      (failure) {
        appLogger.e('Logout failed: ${failure.message}');
      },
      (_) {
        appLogger.i('Logout success');
        emit(const AuthLogoutSuccess());
        emit(const AuthInitial());
      },
    );
  }
}
