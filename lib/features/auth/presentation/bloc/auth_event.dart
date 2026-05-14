import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();
  @override
  List<Object?> get props => [];
}
class UpdateProfileRequested extends AuthEvent {
  final String newName;
  const UpdateProfileRequested(this.newName);
  @override
  List<Object?> get props => [newName];
}
// فحص حالة المستخدم عند فتح التطبيق
class AuthCheckRequested extends AuthEvent {}

// حدث تسجيل الدخول
class LoginRequested extends AuthEvent {
  final String email;
  final String password;
  const LoginRequested(this.email, this.password);
  @override
  List<Object?> get props => [email, password];
}

// حدث إنشاء حساب جديد
class RegisterRequested extends AuthEvent {
  final String email;
  final String password;
  final String username;
  const RegisterRequested(this.email, this.password, this.username);
  @override
  List<Object?> get props => [email, password, username];
}

// حدث تسجيل الخروج
class LogoutRequested extends AuthEvent {}