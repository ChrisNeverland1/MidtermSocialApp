import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:socmedgroup/pages/auth_wrapper.dart';
import '../service/timestamp.dart';
import 'friend_page.dart';
import 'profile_page.dart';
import 'createpost_page.dart';
import '../service/user_search.dart';


class HomePage extends StatelessWidget{
  const HomePage({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Message Board"),
        actions: [
          IconButton(
            icon: Icon(Icons.search),
            onPressed: () {
              showSearch(
                context: context,
                delegate: UserSearchDelegate(),
              );
            },
          ),
          IconButton(
              onPressed: () {
                Navigator.push(
                    context, MaterialPageRoute(builder: (context) => ProfilePage()));

              }
              ,icon: Icon(Icons.person),
          ),



        ],

      ),

      body: StreamBuilder<QuerySnapshot>(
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
                  print(userData);

                  return Card(
                    margin: EdgeInsets.all(8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ListTile(

                          leading: GestureDetector(
                            onTap: () {
                              print('home pic tapped');
                              String selectedUid = userData['uid'];
                              // String selectedUid = results[index].id;

                              Navigator.push(context, MaterialPageRoute(builder: (context) => FriendProfilePage(uid: selectedUid)));
                            },
                            child: CircleAvatar(
                              backgroundImage: NetworkImage(userData['profilePic']),
                            ),
                          ),
                          title: Row(
                            // spacing: 2,
                            children: [
                              Text(userData['name'] ?? "Unknown User" ),
                              Text(
                                ' is Feeling ---',style: TextStyle(fontStyle: FontStyle.italic),
                              ),
                              Text(postData['mood'] ?? 'Moodless')
                            ],
                          ),
                          subtitle: Text(formatTimeAgo(postData['timestamp'])),

                          // subtitle: Text("Posted just now"), // We can format timestamp later

                        ),
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Text(postData['content'], style: TextStyle(fontSize: 16)),
                        ),

                        if (postData['image'] != null && postData['image'] != "")
                          Padding(

                          padding: const EdgeInsets.all(16.0),
                            child: Image.network(
                              postData['image'],
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) => Icon(Icons.broken_image),
                            ),
                        ),


                      ],
                    ),
                  );
                },
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.red[900],
        foregroundColor: Colors.white,

        child: Icon(Icons.add_comment),
        // child: Text('Create Post'),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => CreatePostScreen()),
          );
        },
      ),
    );
  }
}