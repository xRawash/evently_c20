import 'package:evently_app_abbas/core/errors/failures.dart';
import 'package:evently_app_abbas/features/auth/domain/entities/user_entity.dart';
import 'package:evently_app_abbas/features/auth/domain/repositories/auth_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class RegisterUseCase {
  final AuthRepository _authRepository;

  RegisterUseCase(this._authRepository);

  Future<Result<UserEntity>> call({
    required String name,
    required String email,
    required String password,
  }) {
    return _authRepository.registerWithEmailAndPassword(
      name: name,
      email: email,
      password: password,
    );
  }
}
