import 'package:evently_app_abbas/core/errors/failures.dart';
import 'package:evently_app_abbas/features/auth/domain/entities/user_entity.dart';
import 'package:evently_app_abbas/features/auth/domain/repositories/auth_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetCurrentUserUseCase {
  final AuthRepository _authRepository;

  GetCurrentUserUseCase(this._authRepository);

  String? getCurrentUserId() => _authRepository.getCurrentUserId();

  Future<Result<UserEntity?>> call() {
    return _authRepository.getCurrentUser();
  }

  Stream<UserEntity?> watch(String uid) {
    return _authRepository.watchUser(uid);
  }
}
