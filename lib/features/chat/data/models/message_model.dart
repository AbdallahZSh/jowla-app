//In this layer, we will convert the global Entity we designed into a Model that Firestore understands, and we will perform the actual operations.
//It contains data conversion logic to and from Firestore
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/message.dart';

class MessageModel extends Message {
  const MessageModel({
    required super.id,
    required super.productId,
    required super.senderUsername,
    required super.text,
    required super.createdAt,
  });

  // تحويل البيانات القادمة من Firestore إلى كائن برمجى (Model)
  factory MessageModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return MessageModel(
      id: doc.id,
      productId: data['productId'] ?? '',
      senderUsername: data['senderUsername'] ?? '',
      text: data['text'] ?? '',
      // التعامل مع الوقت القادم من Firebase
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  //We used .snapshots() to ensure messages arrived instantly without needing to refresh the page.
  //We sorted the messages by their creation time (createAt) to appear in the correct sequence.
  // تحويل الكائن البرمجي إلى Map لإرساله إلى Firestore
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'productId': productId,
      'senderUsername': senderUsername,
      'text': text,
      'createdAt': FieldValue.serverTimestamp(), // الوقت من سيرفر جوجل لضمان الدقة
    };
  }
}