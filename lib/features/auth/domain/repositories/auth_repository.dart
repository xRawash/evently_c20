import 'package:evently_app_abbas/core/errors/failures.dart';
import 'package:evently_app_abbas/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepository {
  String? getCurrentUserId();
  Future<Result<UserEntity?>> getCurrentUser();
  Stream<UserEntity?> watchUser(String uid);
  Future<Result<UserEntity>> loginWithEmailAndPassword({
    required String email,
    required String password,
  });
  Future<Result<UserEntity>> registerWithEmailAndPassword({
    required String name,
    required String email,
    required String password,
  });
  Future<Result<UserEntity?>> loginWithGoogle();
  Future<Result<void>> signOut();
}
