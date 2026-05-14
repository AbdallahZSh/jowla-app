//Programming Logic (ChatBloc)
// This is the most important file, as we will implement the StreamSubscription pattern to manage the instant messaging conversation and ensure that it is closed when it is no longer needed to prevent memory leakage.
import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/message.dart';
import '../../domain/usecases/send_message_usecase.dart';
import '../../domain/usecases/watch_messages_usecase.dart';
import 'chat_event.dart';
import 'chat_state.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final WatchMessagesUseCase _watch;
  final SendMessageUseCase _send;
  StreamSubscription<List<Message>>? _sub; // اشتراك لمراقبة الرسائل

  ChatBloc({
    required WatchMessagesUseCase watch,
    required SendMessageUseCase send,
  })  : _watch = watch,
        _send = send,
        super(ChatLoading()) {
    on<WatchMessages>(_onWatch);
    on<SendMessage>(_onSend);
    on<NewMessages>(_onNewMessages);
  }

  void _onWatch(WatchMessages e, Emitter<ChatState> emit) {
    _sub?.cancel(); // إلغاء أي اشتراك قديم قبل البدء بجديد
    _sub = _watch.call(e.productId).listen(
          (msgs) => add(NewMessages(msgs)), // عند وصول رسائل، أضف حدث التحديث
      onError: (_) => emit(const ChatError('Failed to load messages')),
    );
  }

  void _onNewMessages(NewMessages e, Emitter<ChatState> emit) {
    emit(ChatLoaded(e.messages)); // تحديث الشاشة بالرسائل الجديدة
  }

  Future<void> _onSend(SendMessage e, Emitter<ChatState> emit) async {
    // إرسال الرسالة عبر الـ Use Case
    await _send.call(
      productId: e.productId,
      text: e.text,
      senderUsername: e.senderUsername,
    );
    // ملاحظة: لا نحتاج لعمل emit هنا لأن الـ Stream سيحدث البيانات تلقائياً
  }

  @override
  Future<void> close() {
    _sub?.cancel(); // إغلاق الاشتراك عند إغلاق الـ Bloc لضمان أداء التطبيق
    return super.close();
  }
}