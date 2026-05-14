/*
We will now move to the Data section, where Firebase actually interacts.

Step 5: Implement the FirebaseAuthRepository
This file is the only one that targets the authentication necessary to import the firebase_auth library.
 */
import 'package:firebase_auth/firebase_auth.dart';
import '../../domain/entities/app_user.dart';
import '../../domain/repositories/auth_repository.dart';

class FirebaseAuthRepository implements AuthRepository {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  // تحويل مستخدم Firebase إلى كيان AppUser الخاص بنا
  AppUser? _mapFirebaseUser(User? user, String? username) {
    if (user == null) return null;
    return AppUser(
      id: user.uid,
      email: user.email ?? '',
      username: username ?? user.displayName ?? '',
    );
  }

  @override
  Future<AppUser?> login(String email, String password) async {
    final credential = await _firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return _mapFirebaseUser(credential.user, null);
  }

  @override
  Future<AppUser?> register(String email, String password, String username) async {
    final credential = await _firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    // تحديث اسم المستخدم في Firebase بعد التسجيل
    await credential.user?.updateDisplayName(username);

    return _mapFirebaseUser(credential.user, username);
  }

  @override
  Future<void> logout() => _firebaseAuth.signOut();

  @override
  Future<AppUser?> getCurrentUser() async {
    final user = _firebaseAuth.currentUser;
    return _mapFirebaseUser(user, null);
  }

  @override
  Future<void> updateDisplayName(String newName) async {
    await _firebaseAuth.currentUser?.updateDisplayName(newName);
  }
}