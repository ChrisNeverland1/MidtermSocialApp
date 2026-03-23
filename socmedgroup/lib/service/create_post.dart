import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

Future<void> createPost(String content, String? imageUrl, String? value) async {
  // 1. Get the current user's UID (The Author)
  String uid = FirebaseAuth.instance.currentUser!.uid;

  // 2. Add a new document to the "posts" collection
  // .add() automatically creates a unique ID for the POST itself
  await FirebaseFirestore.instance.collection('posts').add({
    'content': content,
    'mood': value,
    'authorId': uid,           // This links the post to the user
    'timestamp': FieldValue.serverTimestamp(), // Always use server time!
    'image': (imageUrl != null && imageUrl.isNotEmpty) ? imageUrl : null,
    'likes': 0,
    'shares': 0,
  });

  print("Post Shared!");
}

