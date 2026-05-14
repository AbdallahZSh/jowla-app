//BLoC Layer). This part is the “maestro” that organizes the flow of data, where it receives events (such as a message monitoring request or sending a message) and changes the state (Loading, Loaded, Error).
//Events
import 'package:equatable/equatable.dart';
import '../../domain/entities/message.dart';

abstract class ChatEvent extends Equatable {
  const ChatEvent();
  @override
  List<Object?> get props => [];
}

// لفتح الاتصال وبدء مراقبة الرسائل
class WatchMessages extends ChatEvent {
  final String productId;
  const WatchMessages(this.productId);
  @override
  List<Object?> get props => [productId];
}

// لإرسال رسالة جديدة
class SendMessage extends ChatEvent {
  final String productId;
  final String text;
  final String senderUsername;
  const SendMessage({required this.productId, required this.text, required this.senderUsername});
}

// حدث داخلي يتم استدعاؤه تلقائياً عند وصول رسائل جديدة من الـ Stream
class NewMessages extends ChatEvent {
  final List<Message> messages;
  const NewMessages(this.messages);
  @override
  List<Object?> get props => [messages];
}