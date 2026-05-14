//We will define the required operations without actually performing them. Note that there is no Firebase import here.
import '../entities/message.dart';

abstract class ChatRepository {
  // لمراقبة الرسائل في الوقت الفعلي
  Stream<List<Message>> watchMessages(String productId);

  // لإرسال رسالة جديدة
  Future<void> sendMessage({
    required String productId,
    required String text,
    required String senderUsername,
  });
}