import 'dart:async';

import 'package:evently_app_abbas/core/errors/failures.dart';
import 'package:evently_app_abbas/features/auth/domain/entities/user_entity.dart';
import 'package:evently_app_abbas/features/auth/domain/use_cases/get_current_user_use_case.dart';
import 'package:evently_app_abbas/features/auth/domain/use_cases/login_use_case.dart';
import 'package:evently_app_abbas/features/auth/domain/use_cases/login_with_google_use_case.dart';
import 'package:evently_app_abbas/features/auth/domain/use_cases/register_use_case.dart';
import 'package:evently_app_abbas/features/auth/domain/use_cases/sign_out_use_case.dart';
import 'package:evently_app_abbas/features/auth/presentation/cubit/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class AuthCubit extends Cubit<AuthState> {
  final LoginUseCase _loginUseCase;
  final RegisterUseCase _registerUseCase;
  final LoginWithGoogleUseCase _loginWithGoogleUseCase;
  final GetCurrentUserUseCase _getCurrentUserUseCase;
  final SignOutUseCase _signOutUseCase;

  StreamSubscription<UserEntity?>? _userSubscription;

  AuthCubit(
    this._loginUseCase,
    this._registerUseCase,
    this._loginWithGoogleUseCase,
    this._getCurrentUserUseCase,
    this._signOutUseCase,
  ) : super(const AuthState());

  bool get isLoggedIn => _getCurrentUserUseCase.getCurrentUserId() != null;

  Future<void> loadCurrentUser() async {
    final uid = _getCurrentUserUseCase.getCurrentUserId();
    if (uid == null) {
      emit(const AuthState(status: AuthStatus.unauthenticated));
      return;
    }

    final result = await _getCurrentUserUseCase();
    switch (result) {
      case Success(data: final user):
        if (user != null) {
          _watchUser(user.id);
          emit(state.copyWith(
            status: AuthStatus.authenticated,
            user: user,
            clearSuccess: true,
            clearError: true,
          ));
        } else {
          emit(const AuthState(status: AuthStatus.unauthenticated));
        }
      case ErrorResult(failure: final failure):
        emit(state.copyWith(
          status: AuthStatus.error,
          errorMessage: failure.message,
          clearSuccess: true,
        ));
    }
  }

  void _watchUser(String uid) {
    _userSubscription?.cancel();
    _userSubscription = _getCurrentUserUseCase.watch(uid).listen((user) {
      if (user != null && !isClosed) {
        emit(state.copyWith(
          status: AuthStatus.authenticated,
          user: user,
          clearSuccess: true,
          clearError: true,
        ));
      }
    });
  }

  Future<void> login(String email, String password) async {
    emit(state.copyWith(
      status: AuthStatus.loading,
      clearSuccess: true,
      clearError: true,
    ));
    final result = await _loginUseCase(email: email, password: password);
    switch (result) {
      case Success(data: final user):
        _watchUser(user.id);
        emit(state.copyWith(
          status: AuthStatus.authenticated,
          user: user,
          successMessage: 'Login successful.',
          clearError: true,
        ));
      case ErrorResult(failure: final failure):
        emit(state.copyWith(
          status: AuthStatus.error,
          errorMessage: failure.message,
          clearSuccess: true,
        ));
    }
  }

  Future<void> register(String name, String email, String password) async {
    emit(state.copyWith(
      status: AuthStatus.loading,
      clearSuccess: true,
      clearError: true,
    ));
    final result = await _registerUseCase(
      name: name,
      email: email,
      password: password,
    );
    switch (result) {
      case Success(data: final user):
        _watchUser(user.id);
        emit(state.copyWith(
          status: AuthStatus.authenticated,
          user: user,
          successMessage: 'Account created successfully',
          clearError: true,
        ));
      case ErrorResult(failure: final failure):
        emit(state.copyWith(
          status: AuthStatus.error,
          errorMessage: failure.message,
          clearSuccess: true,
        ));
    }
  }

  Future<void> loginWithGoogle() async {
    emit(state.copyWith(
      status: AuthStatus.loading,
      clearSuccess: true,
      clearError: true,
    ));
    final result = await _loginWithGoogleUseCase();
    switch (result) {
      case Success(data: final user):
        if (user != null) {
          _watchUser(user.id);
          emit(state.copyWith(
            status: AuthStatus.authenticated,
            user: user,
            successMessage: 'Logged in successfully',
            clearError: true,
          ));
        } else {
          emit(const AuthState(status: AuthStatus.unauthenticated));
        }
      case ErrorResult(failure: final failure):
        emit(state.copyWith(
          status: AuthStatus.error,
          errorMessage: failure.message,
          clearSuccess: true,
        ));
    }
  }

  Future<void> signOut() async {
    await _userSubscription?.cancel();
    _userSubscription = null;
    final result = await _signOutUseCase();
    switch (result) {
      case Success():
        emit(const AuthState(
          status: AuthStatus.unauthenticated,
          successMessage: 'Logged out successfully',
        ));
      case ErrorResult(failure: final failure):
        emit(state.copyWith(
          status: AuthStatus.error,
          errorMessage: failure.message,
          clearSuccess: true,
        ));
    }
  }

  @override
  Future<void> close() {
    _userSubscription?.cancel();
    return super.close();
  }
}
