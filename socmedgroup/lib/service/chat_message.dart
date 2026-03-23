import 'package:cloud_firestore/cloud_firestore.dart';

class ChatMessage {
  final String text;
  final String role;
  final String senderId; // <--- Add this
  final DateTime timestamp;

  ChatMessage({
    required this.text,
    required this.role,
    required this.senderId, // <--- Add this
    required this.timestamp
  });

  factory ChatMessage.fromFirestore(Map<String, dynamic> data) {
    return ChatMessage(
      text: data['text'] ?? '',
      role: data['role'] ?? 'user',
      senderId: data['senderId'] ?? '', // <--- Get from Firebase
      timestamp: (data['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}