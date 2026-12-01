import 'package:evently_app_abbas/core/errors/failures.dart';
import 'package:evently_app_abbas/features/auth/data/data_sources/auth_data_source.dart';
import 'package:evently_app_abbas/features/auth/domain/entities/user_entity.dart';
import 'package:evently_app_abbas/features/auth/data/models/user_model.dart';
import 'package:evently_app_abbas/features/auth/domain/repositories/auth_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final AuthDataSource _authDataSource;

  AuthRepositoryImpl(this._authDataSource);

  @override
  String? getCurrentUserId() => _authDataSource.getCurrentUserId();

  @override
  Future<Result<UserEntity?>> getCurrentUser() async {
    try {
      final uid = _authDataSource.getCurrentUserId();
      if (uid == null) return const Success(null);
      final user = await _authDataSource.getUserById(uid);
      return Success(user);
    } catch (_) {
      return const ErrorResult(
        ServerFailure('Failed to load user profile.'),
      );
    }
  }

  @override
  Stream<UserEntity?> watchUser(String uid) {
    return _authDataSource.watchUser(uid);
  }

  @override
  Future<Result<UserEntity>> loginWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final credential =
          await _authDataSource.signInWithEmailAndPassword(email, password);
      final user = await _authDataSource.getUserById(credential.user!.uid);
      if (user == null) {
        return const ErrorResult(AuthFailure('User record not found.'));
      }
      return Success(user);
    } on FirebaseAuthException catch (e) {
      return ErrorResult(_mapLoginAuthException(e));
    } catch (_) {
      return const ErrorResult(
        ServerFailure('Something went wrong. Please try again.'),
      );
    }
  }

  @override
  Future<Result<UserEntity>> registerWithEmailAndPassword({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final credential =
          await _authDataSource.createUserWithEmailAndPassword(email, password);
      final user = UserModel(
        id: credential.user!.uid,
        name: name,
        email: email,
      );
      await _authDataSource.addUserToFireStore(user);
      return Success(user);
    } on FirebaseAuthException catch (e) {
      return ErrorResult(_mapRegisterAuthException(e));
    } catch (_) {
      return const ErrorResult(
        ServerFailure('Something went wrong. Please try again.'),
      );
    }
  }

  @override
  Future<Result<UserEntity?>> loginWithGoogle() async {
    try {
      final user = await _authDataSource.signInWithGoogle();
      return Success(user);
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) {
        return const ErrorResult(CancelledFailure());
      }
      return const ErrorResult(
        AuthFailure('Google sign-in failed. Please try again.'),
      );
    } on FirebaseAuthException catch (e) {
      return ErrorResult(_mapGoogleAuthException(e));
    } catch (_) {
      return const ErrorResult(
        ServerFailure('Something went wrong. Please try again.'),
      );
    }
  }

  @override
  Future<Result<void>> signOut() async {
    try {
      await _authDataSource.signOut();
      return const Success(null);
    } catch (_) {
      return const ErrorResult(
        ServerFailure('Failed to sign out. Please try again.'),
      );
    }
  }

  Failure _mapLoginAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-credential':
      case 'user-not-found':
      case 'wrong-password':
        return const AuthFailure('Wrong email or password.');
      case 'user-disabled':
        return const AuthFailure('This account has been disabled.');
      case 'too-many-requests':
        return const AuthFailure('Too many attempts. Try again later.');
      case 'network-request-failed':
        return const NetworkFailure();
      default:
        return const AuthFailure('Login failed. Please try again.');
    }
  }

  Failure _mapRegisterAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case 'email-already-in-use':
        return const AuthFailure('Email already in use');
      case 'weak-password':
        return const AuthFailure('Password is too weak');
      case 'invalid-email':
        return const AuthFailure('Invalid email address');
      case 'network-request-failed':
        return const NetworkFailure();
      default:
        return const AuthFailure('Sign up failed. Please try again.');
    }
  }

  Failure _mapGoogleAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case 'account-exists-with-different-credential':
        return const AuthFailure(
          'An account already exists with a different sign-in method.',
        );
      case 'invalid-credential':
        return const AuthFailure(
          'The Google credential is invalid or expired.',
        );
      case 'user-disabled':
        return const AuthFailure('This account has been disabled.');
      case 'network-request-failed':
        return const NetworkFailure();
      default:
        return const AuthFailure('Sign-in failed. Please try again.');
    }
  }
}
