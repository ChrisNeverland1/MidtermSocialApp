// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
//
// final FirebaseAuth auth = FirebaseAuth.instance;
// final String userEmail = "user@example.com"; // Get this from a TextField
//
//
//
// Future<void> sendPasswordReset(String emaul) async {
//   try {
//     await auth.sendPasswordResetEmail(email: email);
//
//     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(;'Password reset Email sent.')));
//   }
//   on FirebaseAuthException catch(e) {
//     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('ERROR: ${e.message}  ')));
//   }
// }
//
