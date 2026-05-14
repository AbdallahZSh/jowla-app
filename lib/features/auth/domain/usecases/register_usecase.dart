import '../entities/app_user.dart';
import '../repositories/auth_repository.dart';

class RegisterUseCase {
  final AuthRepository repository;
  RegisterUseCase(this.repository);

  Future<AppUser?> call(String email, String password, String username) {
    return repository.register(email, password, username);
  }
}