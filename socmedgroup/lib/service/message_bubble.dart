import 'package:flutter/material.dart';
// import '/models/chat_message.dart';
import 'chat_message.dart';


class MessageBubble extends StatelessWidget {
  final ChatMessage message;
  final String currentUserId; // <--- Add this to identify "Me"

  const MessageBubble({
    Key? key,
    required this.message,
    required this.currentUserId
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Logic: If the message's senderId matches my ID, it's my message (Right side)
    final bool isMe = message.senderId == currentUserId;

    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isMe
              ? Colors.blue[300] // My messages
              : Colors.pink[100], // Their messages
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(18),
            topRight: Radius.circular(18),
            bottomLeft: isMe ? Radius.circular(18) : Radius.circular(0),
            bottomRight: isMe ? Radius.circular(0) : Radius.circular(18),
          ),
        ),
        child: Text(
            message.text,
            style: TextStyle(fontSize: 16, color: isMe ? Colors.white : Colors.black87)
        ),
      ),
    );
  }
}