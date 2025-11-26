import 'package:dart_auth_demo/core/usecases/usecase.dart';
import 'package:dart_auth_demo/features/auth/domain/repositories/auth_repository.dart';
import 'package:dart_auth_demo/features/auth/domain/usecases/delete_account.dart';
import 'package:dart_auth_demo/features/auth/domain/usecases/forgot_password.dart';
import 'package:dart_auth_demo/features/auth/domain/usecases/login_user.dart';
import 'package:dart_auth_demo/features/auth/domain/usecases/signup_user.dart';
import 'package:dart_auth_demo/features/auth/presentation/bloc/auth_event.dart';
import 'package:dart_auth_demo/features/auth/presentation/bloc/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUser _loginUser;
  final SignupUser _signupUser;
  final ForgotPassword _forgotPassword;
  final DeleteAccount _deleteAccount;
  final AuthRepository _authRepository; // Directly using repo for status check & logout for simplicity 
                                        // (or we could create usecases for them too, but let's be pragmatic)

  AuthBloc({
    required LoginUser loginUser,
    required SignupUser signupUser,
    required ForgotPassword forgotPassword,
    required DeleteAccount deleteAccount,
    required AuthRepository authRepository,
  })  : _loginUser = loginUser,
        _signupUser = signupUser,
        _forgotPassword = forgotPassword,
        _deleteAccount = deleteAccount,
        _authRepository = authRepository,
        super(AuthInitial()) {
    on<AuthCheckStatus>(_onCheckStatus);
    on<AuthLoginRequested>(_onLoginRequested);
    on<AuthSignupRequested>(_onSignupRequested);
    on<AuthForgotPasswordRequested>(_onForgotPasswordRequested);
    on<AuthLogoutRequested>(_onLogoutRequested);
    on<AuthDeleteAccountRequested>(_onDeleteAccountRequested);
  }

  Future<void> _onCheckStatus(
    AuthCheckStatus event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final result = await _authRepository.getCurrentUser();
    result.fold(
      (failure) => emit(AuthUnauthenticated()),
      (user) {
        if (user != null) {
          emit(AuthAuthenticated(user));
        } else {
          emit(AuthUnauthenticated());
        }
      },
    );
  }

  Future<void> _onLoginRequested(
    AuthLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final result = await _loginUser(
      LoginUserParams(email: event.email, password: event.password),
    );
    result.fold(
      (failure) => emit(AuthFailure(failure.message)),
      (user) => emit(AuthAuthenticated(user)),
    );
  }

  Future<void> _onSignupRequested(
    AuthSignupRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final result = await _signupUser(
      SignupUserParams(email: event.email, password: event.password),
    );
    result.fold(
      (failure) => emit(AuthFailure(failure.message)),
      (user) => emit(AuthAuthenticated(user)),
    );
  }

  Future<void> _onForgotPasswordRequested(
    AuthForgotPasswordRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final result = await _forgotPassword(
      ForgotPasswordParams(email: event.email),
    );
    result.fold(
      (failure) => emit(AuthFailure(failure.message)),
      (_) => emit(AuthPasswordResetMailSent()),
    );
  }

  Future<void> _onLogoutRequested(
    AuthLogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    await _authRepository.logout();
    emit(AuthUnauthenticated());
  }

  Future<void> _onDeleteAccountRequested(
    AuthDeleteAccountRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final result = await _deleteAccount(NoParams());
    result.fold(
      (failure) => emit(AuthFailure(failure.message)),
      (_) => emit(AuthAccountDeleted()),
    );
  }
}
