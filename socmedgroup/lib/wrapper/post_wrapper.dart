import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../service/timestamp.dart';



class UserDataWrapper extends StatelessWidget{

  final Widget Function(BuildContext context, Map<String, dynamic> userData)builder;

  UserDataWrapper({required this.builder});

  @override
  Widget build(BuildContext context) {
    final String uid = FirebaseAuth.instance.currentUser!.uid;

    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection('posts').orderBy('timestamp', descending: true) // Newest on top!
          .snapshots(),
      builder: (context, snapshot) {


        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        }

        var posts = snapshot.data!.docs;

        if (posts.isEmpty) {
          return Center(child: Text("No posts yet. Be the first!"));
        }


        return ListView.builder(
          itemCount: posts.length,
          itemBuilder: (context, index) {

            var postData = posts[index].data() as Map<String, dynamic>;

            String authorId = postData['authorId']; // The link to the user



            // 2. THE NESTED LOOKUP: Get the author's details for THIS post
            return FutureBuilder<DocumentSnapshot>(
              future: FirebaseFirestore.instance.collection('users').doc(authorId).get(),
              builder: (context, userSnapshot) {


                // While loading the name/pic, show a placeholder row

                // if (!userSnapshot.hasData) {
                //   return ListTile(
                //       title: Text("Loading..."),
                //       subtitle: Text("Loading Post..."),
                //       // subtitle: Text(postData['content'])
                //   );
                // }

                if (userSnapshot.connectionState == ConnectionState.waiting) {
                  return ListTile(title: Text("Loading author..."));
                }

                if (!userSnapshot.hasData || !userSnapshot.data!.exists) {
                  return ListTile(
                    title: Text("Unknown User"), // Show this if the author was deleted
                    subtitle: Text(postData['content']),
                  );
                }




                var userData = userSnapshot.data!.data() as Map<String, dynamic>;

                return Card(
                  margin: EdgeInsets.all(8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ListTile(
                        leading: CircleAvatar(
                          backgroundImage: NetworkImage(userData['profilePic']),
                        ),
                        title: Text(userData['name'] ?? "Unknown User"),

                        subtitle: Text(formatTimeAgo(postData['timestamp'])),
                        // subtitle: Text("Posted just now"), // We can format timestamp later


                      ),
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Text(postData['content'], style: TextStyle(fontSize: 16)),
                      ),
                    ],
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

}