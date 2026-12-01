import 'package:evently_app_abbas/core/errors/failures.dart';
import 'package:evently_app_abbas/features/auth/domain/entities/user_entity.dart';
import 'package:evently_app_abbas/features/auth/domain/repositories/auth_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class LoginUseCase {
  final AuthRepository _authRepository;

  LoginUseCase(this._authRepository);

  Future<Result<UserEntity>> call({
    required String email,
    required String password,
  }) {
    return _authRepository.loginWithEmailAndPassword(
      email: email,
      password: password,
    );
  }
}
