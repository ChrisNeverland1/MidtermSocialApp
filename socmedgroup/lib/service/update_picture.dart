import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';




Future<void> updatePicture(String profilepicture) async {
  String uid = FirebaseAuth.instance.currentUser!.uid;
  await FirebaseFirestore.instance.collection('users').doc(uid).set({
    'profilePic': profilepicture,
  }, SetOptions(merge: true));

  print("Profile Updated!");
}


Future<void> updateCover(String coverPhoto) async {
  String uid = FirebaseAuth.instance.currentUser!.uid;
  await FirebaseFirestore.instance.collection('users').doc(uid).set({

    'coverPhoto': coverPhoto,

  }, SetOptions(merge: true));


  print("Profile Updated!");
}