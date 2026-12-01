import 'package:evently_app_abbas/core/errors/failures.dart';
import 'package:evently_app_abbas/features/auth/domain/entities/user_entity.dart';
import 'package:evently_app_abbas/features/auth/domain/repositories/auth_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class LoginWithGoogleUseCase {
  final AuthRepository _authRepository;

  LoginWithGoogleUseCase(this._authRepository);

  Future<Result<UserEntity?>> call() {
    return _authRepository.loginWithGoogle();
  }
}
