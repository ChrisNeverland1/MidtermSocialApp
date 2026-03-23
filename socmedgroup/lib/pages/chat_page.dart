import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../service/input_bar.dart';
import '../service/message_bubble.dart';
import '../service/chat_message.dart';

class ChatScreen extends StatefulWidget {
  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final ScrollController _scrollController = ScrollController();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // This is the unique ID for your conversation.
  // For a private chat, this would be a combination of both User IDs.
  final String chatId = "global_chat_room";

  // 🔥 SEND MESSAGE TO FIREBASE
  Future<void> _handleSend(String text) async {
    if (text.trim().isEmpty) return;

    final user = _auth.currentUser;
    if (user == null) {
      print("User not logged in!");
      return;
    }

    try {
      await _firestore
          .collection('chats')
          .doc(chatId)
          .collection('messages')
          .add({
        'text': text,
        'senderId': user.uid, // Storing WHO sent it
        'role': 'user',
        'timestamp': FieldValue.serverTimestamp(), // Firestore server time
      });

      // We don't need setState() because StreamBuilder handles the UI update!
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error sending: $e")),
      );
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Get the current user's ID to pass to the MessageBubble
    final String currentUserId = _auth.currentUser?.uid ?? "anonymous";

    return Scaffold(
      appBar: AppBar(
        title: Text('Friend Chat', style: TextStyle(color: Colors.pink[100])),
        backgroundColor: Colors.blueAccent[200],
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () => _auth.signOut(), // Handy for testing different users
          )
        ],
      ),
      body: Column(
        children: [
          // 🔥 REAL-TIME MESSAGE STREAM
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: _firestore
                  .collection('chats')
                  .doc(chatId)
                  .collection('messages')
                  .orderBy('timestamp', descending: true)
                  .snapshots(),
              builder: (context, snapshot) {
                // 1. Check for errors
                if (snapshot.hasError) {
                  return Center(child: Text("Something went wrong..."));
                }

                // 2. Show loading while waiting for first bit of data
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                }

                final docs = snapshot.data!.docs;

                // 3. Show empty state if no messages exist
                if (docs.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.chat_bubble_outline, size: 80, color: Colors.grey[400]),
                        SizedBox(height: 16),
                        Text('No messages here yet. Say hi!',
                            style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                  );
                }

                // 4. Render the list of messages
                return ListView.builder(
                  controller: _scrollController,
                  reverse: true, // Newest messages at bottom
                  itemCount: docs.length,
                  itemBuilder: (context, index) {
                    final data = docs[index].data() as Map<String, dynamic>;

                    // Convert Firestore map to our local ChatMessage object
                    final msg = ChatMessage(
                      text: data['text'] ?? '',
                      role: data['role'] ?? 'user',
                      senderId: data['senderId'] ?? '',
                      timestamp: (data['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now(),
                    );

                    return MessageBubble(
                      message: msg,
                      currentUserId: currentUserId, // Passed so bubble knows alignment
                    );
                  },
                );
              },
            ),
          ),

          // The text input bar
          InputBar(onSendMessage: _handleSend),
        ],
      ),
    );
  }
}