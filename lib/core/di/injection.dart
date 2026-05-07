//This stage is the "glue" that holds everything we've written together, as it tells the application how to find the correct version of the Repository and Use Cases when needed.
import 'package:get_it/get_it.dart'; // المكتبة المسؤولة عن getIt
import 'package:cloud_firestore/cloud_firestore.dart'; // المكتبة المسؤولة عن FirebaseFirestore
import '../../features/chat/data/repositories/firestore_chat_repository.dart';
import '../../features/chat/domain/repositories/chat_repository.dart';
import '../../features/chat/domain/usecases/send_message_usecase.dart';
import '../../features/chat/domain/usecases/watch_messages_usecase.dart';
import '../../features/chat/presentation/bloc/chat_bloc.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  // الكود الخاص بك هنا سيعمل الآن بشكل صحيح
  getIt.registerLazySingleton(() => FirebaseFirestore.instance);

  getIt.registerLazySingleton<ChatRepository>(
        () => FirestoreChatRepository(getIt()),
  );

  getIt.registerLazySingleton(() => WatchMessagesUseCase(getIt()));
  getIt.registerLazySingleton(() => SendMessageUseCase(getIt()));

  getIt.registerFactory(() => ChatBloc(
    watch: getIt(),
    send: getIt(),
  ));
}
//LazySingleton: This means the object will only be created on its first call and will remain constant throughout the application's lifespan. This is excellent for databases and repositories.
//
// Factory: This means that each time we open the conversation screen for a specific product, a "fresh" copy of the BLoC will be created. This is crucial for resetting the previous conversation state.
//
// getIt(): We use this inside parentheses to make the library automatically search for the required dependencies for the constructor.