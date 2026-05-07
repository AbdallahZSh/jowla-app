//Implementing the Repository (Actual Work)
//It will connect directly to Firestore
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/message.dart';
import '../../domain/repositories/chat_repository.dart';
import '../models/message_model.dart';

class FirestoreChatRepository implements ChatRepository {
  final FirebaseFirestore _firestore;

  FirestoreChatRepository(this._firestore);

  @override
  Stream<List<Message>> watchMessages(String productId) {
    return _firestore
        .collection('chats')
        .doc(productId)
        .collection('messages')
        .orderBy('createdAt', descending: false) // من الأقدم للأحدث كما هو مطلوب
        .snapshots()
        .map((snapshot) => snapshot.docs
        .map((doc) => MessageModel.fromFirestore(doc))
        .toList());
  }

  @override
  Future<void> sendMessage({
    required String productId,
    required String text,
    required String senderUsername,
  }) async {
    final docRef = _firestore
        .collection('chats')
        .doc(productId)
        .collection('messages')
        .doc();

    await docRef.set({
      'id': docRef.id,
      'productId': productId,
      'senderUsername': senderUsername,
      'text': text,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
}