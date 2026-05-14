import '../entities/app_user.dart';

abstract class AuthRepository {
  Future<AppUser?> login(String email, String password);
  Future<AppUser?> register(String email, String password, String username);
  Future<void> logout();
  Future<AppUser?> getCurrentUser();
  Future<void> updateDisplayName(String newName);
}