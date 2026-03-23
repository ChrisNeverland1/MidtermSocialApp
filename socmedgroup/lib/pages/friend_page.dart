
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../service/timestamp.dart';
import 'image_page.dart';

import 'chat_page.dart';


class FriendProfilePage extends StatelessWidget {
  final String uid; // The ID of the person we clicked on
  const FriendProfilePage({super.key, required this.uid});



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Friend's Profile"),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                  context, MaterialPageRoute(builder: (context) => ChatScreen())); //message screen
            }
            ,icon: Icon(Icons.message),
          ),
        ],
      ),
        body: StreamBuilder(
            stream: FirebaseFirestore.instance.collection('users').doc(uid).snapshots(),
            builder: (context, snapshot) {

              if (snapshot.connectionState == ConnectionState.waiting){
                return Center(child: CircularProgressIndicator());
              }
              if (!snapshot.hasData || !snapshot.data!.exists){
                return Center(child: Text('User Doesnt Exist!'));
              }
              print('Here is $snapshot');

              var userData = snapshot.data!.data() as Map<String, dynamic>;

              print(userData);

              return Padding(
                padding: EdgeInsets.all(8),
                child: ListView(
                  children: [
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        // 1. Rectangle Image (Background)

                        GestureDetector(
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => FullScreenImage(imageUrl: userData['coverPhoto'])));
                          },
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(15),
                            child: Image.network(
                                userData['coverPhoto'],
                                width: double.infinity,
                                height: 300,
                                fit: BoxFit.cover),
                          ),
                        ),
                        // 2. Circle Image (Overlay)
                        Positioned(
                          bottom: 20, // Positioned partially outside
                          left: 20,
                          child: GestureDetector(
                            onTap: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => FullScreenImage(imageUrl: userData['profilePic'])));
                            },
                            child:  CircleAvatar(
                              radius: 100,
                              backgroundColor: Colors.blueGrey[300],
                              child: ClipOval(
                                child: Image.network(
                                    userData['profilePic'],
                                    width: 190,
                                    height: 190,
                                    fit: BoxFit.cover),
                              ),
                            ),
                          )
                        ),
                        // Positioned(
                        //   bottom: 40, // Positioned partially outside
                        //   left: 210,
                        //   child: Text(userData['name'],
                        //     style: TextStyle(
                        //       fontSize: 30,
                        //       fontWeight: FontWeight.bold,
                        //     ),
                        //   ),
                        // ),
                        Positioned(
                          bottom: 30, // Positioned partially outside
                          left: 180,
                          height: 40,


                          child: TextButton(
                            onPressed: () {},

                            style: IconButton.styleFrom(

                              foregroundColor: Colors.black,
                              backgroundColor: Colors.white,
                              hoverColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10.0), // Adjust radius for desired roundness
                              ),
                            ),
                            child: Text(
                              userData['name'],
                              style: TextStyle(
                                fontSize: 20,

                              ),

                            ),

                          ),
                        ),
                      ],
                    ),
                    Divider(),

                    Padding(
                      padding: EdgeInsetsGeometry.all(5),
                      child: Container(
                          height: 100,
                          color: Colors.white60,
                          padding: EdgeInsetsGeometry.all(30),

                          child: Text(userData['bio'],
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold
                            ),
                          )
                      ),
                    ),
                    Divider(),

                    StreamBuilder<QuerySnapshot>(
                        stream: FirebaseFirestore.instance
                            .collection('posts')
                            .where('authorId', isEqualTo: uid)
                            .orderBy('timestamp', descending: true)
                            .snapshots(),
                        builder: (context, snapshot) {
                          if (snapshot.connectionState == ConnectionState.waiting) {
                            return Center(child: CircularProgressIndicator());
                          }

                          if (snapshot.hasError) {
                            // This will show you exactly why it's failing
                            print('Error: ${snapshot.error}');
                            return Text('Error: ${snapshot.error}');
                          }


                          // Check if data is null before accessing docs
                          if (!snapshot.hasData) return Text("Loading...");

                          var myPosts = snapshot.data!.docs;

                          if (myPosts.isEmpty) {
                            return Padding(
                              padding: EdgeInsets.all(20),
                              child: Center(child: Text("Haven't posted anything yet.")),
                            );
                          }

                          return ListView.builder(
                            shrinkWrap: true, // Crucial: lets the inner list fit inside the outer list
                            physics: NeverScrollableScrollPhysics(), // Disables inner scrolling
                            itemCount: myPosts.length,
                            itemBuilder: (context, index) {
                              var post = myPosts[index].data() as Map<String, dynamic>;
                              return Card(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      ListTile(
                                        leading: CircleAvatar(
                                          backgroundImage: NetworkImage(userData['profilePic']),
                                        ),
                                        title:Row(
                                          // spacing: 2,
                                          children: [
                                            Text(userData['name'] ?? "Unknown User" ),

                                            Text(' is Feeling ---',style: TextStyle(fontStyle: FontStyle.italic),),

                                            Text(post['mood'] ?? 'Moodless')
                                          ],
                                        ),
                                        subtitle: Text(formatTimeAgo(post['timestamp'])),

                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(16.0),
                                        child: Text(post['content'], style: TextStyle(fontSize: 16)),
                                      ),

                                      if (post['image'] != null && post['image'] != "")
                                        Padding(
                                          padding: const EdgeInsets.all(16.0),
                                          child: Image.network(
                                            post['image'],
                                            fit: BoxFit.cover,
                                            errorBuilder: (context, error, stackTrace) => Icon(Icons.broken_image),
                                          ),
                                        ),

                                    ],
                                  )


                              );
                            },
                          );
                        }),


                  ],


                ),

              );

            }



        )
    );
  }
}
