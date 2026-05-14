import 'package:get_it/get_it.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

// ================= AUTH =================
import '../../features/auth/data/repositories/firebase_auth_repository.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';

import '../../features/auth/domain/usecases/login_usecase.dart';
import '../../features/auth/domain/usecases/register_usecase.dart';
import '../../features/auth/domain/usecases/get_current_user_usecase.dart';
import '../../features/auth/domain/usecases/update_profile_usecase.dart';
import '../../features/auth/domain/usecases/logout_usecase.dart';

import '../../features/auth/presentation/bloc/auth_bloc.dart';

// ================= CHAT =================
import '../../features/chat/data/repositories/firestore_chat_repository.dart';
import '../../features/chat/domain/repositories/chat_repository.dart';

import '../../features/chat/domain/usecases/send_message_usecase.dart';
import '../../features/chat/domain/usecases/watch_messages_usecase.dart';

import '../../features/chat/presentation/bloc/chat_bloc.dart';

// ================= CART =================
import '../../features/cart/bloc/cart_bloc.dart';

// ================= CATEGORY =================
import '../../features/category/bloc/category_bloc.dart';

final getIt = GetIt.instance;

void setupDependencies() {

  // =========================================
  // FIREBASE
  // =========================================

  if (!getIt.isRegistered<FirebaseFirestore>()) {
    getIt.registerLazySingleton<FirebaseFirestore>(
          () => FirebaseFirestore.instance,
    );
  }

  // =========================================
  // REPOSITORIES
  // =========================================

  if (!getIt.isRegistered<AuthRepository>()) {
    getIt.registerLazySingleton<AuthRepository>(
          () => FirebaseAuthRepository(),
    );
  }

  if (!getIt.isRegistered<ChatRepository>()) {
    getIt.registerLazySingleton<ChatRepository>(
          () => FirestoreChatRepository(getIt()),
    );
  }

  // =========================================
  // AUTH USE CASES
  // =========================================

  if (!getIt.isRegistered<LoginUseCase>()) {
    getIt.registerLazySingleton(
          () => LoginUseCase(getIt()),
    );
  }

  if (!getIt.isRegistered<RegisterUseCase>()) {
    getIt.registerLazySingleton(
          () => RegisterUseCase(getIt()),
    );
  }

  if (!getIt.isRegistered<GetCurrentUserUseCase>()) {
    getIt.registerLazySingleton(
          () => GetCurrentUserUseCase(getIt()),
    );
  }

  if (!getIt.isRegistered<UpdateProfileUseCase>()) {
    getIt.registerLazySingleton(
          () => UpdateProfileUseCase(getIt()),
    );
  }

  if (!getIt.isRegistered<LogoutUseCase>()) {
    getIt.registerLazySingleton(
          () => LogoutUseCase(getIt()),
    );
  }

  // =========================================
  // CHAT USE CASES
  // =========================================

  if (!getIt.isRegistered<WatchMessagesUseCase>()) {
    getIt.registerLazySingleton(
          () => WatchMessagesUseCase(getIt()),
    );
  }

  if (!getIt.isRegistered<SendMessageUseCase>()) {
    getIt.registerLazySingleton(
          () => SendMessageUseCase(getIt()),
    );
  }

  // =========================================
  // AUTH BLOC
  // =========================================

  if (!getIt.isRegistered<AuthBloc>()) {
    getIt.registerFactory<AuthBloc>(
          () => AuthBloc(
        loginUseCase: getIt(),
        registerUseCase: getIt(),
        getCurrentUserUseCase: getIt(),
        logoutUseCase: getIt(),
        updateProfileUseCase: getIt(),
      ),
    );
  }

  // =========================================
  // CHAT BLOC
  // =========================================

  if (!getIt.isRegistered<ChatBloc>()) {
    getIt.registerFactory<ChatBloc>(
          () => ChatBloc(
        watch: getIt(),
        send: getIt(),
      ),
    );
  }

  // =========================================
  // CART BLOC
  // =========================================

  if (!getIt.isRegistered<CartBloc>()) {
    getIt.registerFactory<CartBloc>(
          () => CartBloc(),
    );
  }

  // =========================================
  // CATEGORY BLOC
  // =========================================

  if (!getIt.isRegistered<CategoryBloc>()) {
    getIt.registerFactory<CategoryBloc>(
          () => CategoryBloc(getIt()),
    );
  }
}