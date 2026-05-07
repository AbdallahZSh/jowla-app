//Sending messages:
import '../repositories/chat_repository.dart';

class SendMessageUseCase {
  final ChatRepository repository;

  SendMessageUseCase(this.repository);

  Future<void> call({
    required String productId,
    required String text,
    required String senderUsername,
  }) async {
    return await repository.sendMessage(
      productId: productId,
      text: text,
      senderUsername: senderUsername,
    );
  }
}