import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/register_usecase.dart';
import '../../domain/usecases/get_current_user_usecase.dart';
import '../../domain/usecases/logout_usecase.dart'; // ستحتاج لإنشاء هذا الملف أيضاً ببساطة
import '../../domain/usecases/update_profile_usecase.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase loginUseCase;
  final RegisterUseCase registerUseCase;
  final GetCurrentUserUseCase getCurrentUserUseCase;
  final LogoutUseCase logoutUseCase;
  final UpdateProfileUseCase updateProfileUseCase; // 1. أضف هذا السطر هنا

  AuthBloc({
    required this.loginUseCase,
    required this.registerUseCase,
    required this.getCurrentUserUseCase,
    required this.logoutUseCase,
    required this.updateProfileUseCase, // 2. وأضفه هنا أيضاً
  }) : super(AuthInitial()) {

    // فحص حالة المستخدم عند البداية
    on<AuthCheckRequested>((event, emit) async {
      final user = await getCurrentUserUseCase();
      if (user != null) {
        emit(AuthAuthenticated(user));
      } else {
        emit(AuthUnauthenticated());
      }
    });

    on<LoginRequested>((event, emit) async {
      emit(AuthLoading());
      try {
        final user = await loginUseCase(event.email, event.password);
        if (user != null) {
          emit(AuthAuthenticated(user));
        } else {
          emit(const AuthError("فشل تسجيل الدخول"));
        }
      } catch (e) {
        emit(AuthError(e.toString()));
      }
    });

    on<RegisterRequested>((event, emit) async {
      emit(AuthLoading());
      try {
        final user = await registerUseCase(event.email, event.password, event.username);
        if (user != null) {
          emit(AuthAuthenticated(user));
        } else {
          emit(const AuthError("فشل إنشاء الحساب"));
        }
      } catch (e) {
        emit(AuthError(e.toString()));
      }
    });

    on<LogoutRequested>((event, emit) async {
      // هنا يمكنك استدعاء logout من المستودع مباشرة أو عبر usecase
      emit(AuthUnauthenticated());
    });

    on<UpdateProfileRequested>((event, emit) async {
      emit(AuthLoading());
      try {
        await updateProfileUseCase(event.newName);
        // بعد التحديث، نطلب بيانات المستخدم المحدثة
        final updatedUser = await getCurrentUserUseCase();
        if (updatedUser != null) {
          emit(AuthAuthenticated(updatedUser));
        }
      } catch (e) {
        emit(AuthError(e.toString()));
      }
    });
  }
}