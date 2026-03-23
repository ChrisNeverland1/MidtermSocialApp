// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
//
//
//
// class UserDataWrapper extends StatelessWidget{
//
//   final Widget Function(BuildContext context, Map<String, dynamic> userData)builder;
//
//   const UserDataWrapper({super.key, required this.builder});
//
//   @override
//   Widget build(BuildContext context) {
//     final String uid = FirebaseAuth.instance.currentUser!.uid;
//
//     return StreamBuilder(
//       stream: FirebaseFirestore.instance.collection('users').doc(uid).snapshots(),
//       builder: (context, snapshot) {
//         if (snapshot.connectionState == ConnectionState.waiting) {
//           return Center(child: CircularProgressIndicator(),);
//
//         }
//         var userData = snapshot.data?.data() ?? {};
//
//         return builder(context, userData);
//       },
//     );
//   }
//
// }