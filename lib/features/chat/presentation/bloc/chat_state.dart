//States
import 'package:equatable/equatable.dart';
import '../../domain/entities/message.dart';

abstract class ChatState extends Equatable {
  const ChatState();
  @override
  List<Object?> get props => [];
}

class ChatLoading extends ChatState {} // حالة التحميل الأولية

class ChatLoaded extends ChatState { // حالة عرض الرسائل
  final List<Message> messages;
  const ChatLoaded(this.messages);
  @override
  List<Object?> get props => [messages];
}

class ChatError extends ChatState { // حالة حدوث خطأ
  final String message;
  const ChatError(this.message);
  @override
  List<Object?> get props => [message];
}