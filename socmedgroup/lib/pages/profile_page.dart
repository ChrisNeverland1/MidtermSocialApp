import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:socmedgroup/pages/edit_profile_page.dart';
import 'package:socmedgroup/pages/update_picture.dart';
import 'package:socmedgroup/wrapper/user_wrapper.dart';
import 'auth_wrapper.dart';
// import 'package:socmedgroup/service/update_picture.dart';

import '../service/timestamp.dart';
import 'image_page.dart';



class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});
  @override
  State<ProfilePage> createState() => _ProfilePageeState();
}

class _ProfilePageeState extends State<ProfilePage> {

  TextEditingController idController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController salaryController = TextEditingController();

  // final nameController = TextEditingController();
  final bioController = TextEditingController();
  final String uid = FirebaseAuth.instance.currentUser!.uid;


  final db = FirebaseFirestore.instance;


  Future<void> saveProfile() async {
    await FirebaseFirestore.instance.collection('users').doc(uid).set({
      'name': nameController.text,
      'bio': bioController.text,
      'uid': uid,
      // 'profilePic': "",
      // 'coverPhoto': "",
      // 'createdAt': DateTime.now(),
    }, SetOptions(merge: true));

    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Profile Updated')));
  }

  void clearFields() {
    idController.clear();
    nameController.clear();
    salaryController.clear();
  }

  @override
  Widget build(BuildContext context) {
    // final user = FirebaseAuth.instance.currentUser;
    // if (user == null) {
    //   return const Scaffold(
    //       body: Center(
    //           child: CircularProgressIndicator()
    //       )
    //   );
    // }



    return UserDataWrapper(
      builder: (context, userData) {
        return Scaffold(
          appBar: AppBar(

            // title: Text(userData['name'] ?? "User"),
            title: Text('Profile'),

            actions: [

              IconButton(
                icon: Icon(Icons.logout),

                onPressed: () async {
                  await FirebaseAuth.instance.signOut();

                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (context) => const AuthWrapper()),
                        (route) => false,
                  );
                },

              ),
              IconButton(
                  onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => EditProfilePage()));
              },
                  icon: Icon(Icons.settings)),

            ],

          ),
          // body: Center(child: Text("Bio: ${userData['bio']}")),

          body: Padding(
            padding: EdgeInsets.all(8),
            child: ListView(
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [

                    //BACKGROUND / COVER PHOTO
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                            context, MaterialPageRoute(builder: (context) => FullScreenImage(imageUrl: userData['coverPhoto'])));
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

                    //PROFILE PHOTO
                    Positioned(
                      bottom: 20,
                      left: 20,
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                              context, MaterialPageRoute(builder: (context) => FullScreenImage(imageUrl: userData['profilePic'])));
                        },
                        child: CircleAvatar(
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

                    //USERNAME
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
                            fontWeight: FontWeight.bold

                          ),

                        ),


                      ),
                    ),

                    //UPDATE BTN PROFILE PHOTO
                    Positioned(
                      bottom: 30,
                      left: 35,
                      child: IconButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => UpdatePicture()),
                            );
                          }, icon: Icon(Icons.edit, opticalSize: 5,),

                        style: IconButton.styleFrom(

                          foregroundColor: Colors.white,
                          backgroundColor: Colors.white10,
                          hoverColor: Colors.blueGrey[900],
                        ),
                      )
                    ),

                    //UPDATE BTN COVER PHOTO
                    Positioned(
                        bottom: 30,
                        right: 10,
                        child: IconButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => UpdateCover()),
                            );
                          }, icon: Icon(Icons.edit, opticalSize: 5,),

                          style: IconButton.styleFrom(

                            foregroundColor: Colors.white,
                            backgroundColor: Colors.white10,
                            hoverColor: Colors.blueGrey[900],
                          ),
                        )
                    ),
                  ],
                ),

                Divider(),

                //BIO
                Padding(
                  padding: EdgeInsetsGeometry.all(5),
                  child: Container(
                      height: 80,

                      color: Colors.white60,
                      padding: EdgeInsetsGeometry.all(30),

                      child: Text(userData['bio'],


                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold
                        ),
                      )
                  ),
                ),

                Divider(),

                //USER'S POST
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
                          child: Center(child: Text("You haven't posted anything yet.")),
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
                                  trailing: Icon(Icons.more_vert),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: Text(post['content'], style: TextStyle(fontSize: 16)),
                                ),
                                if (post['image'] != null && post['image'] != "")
                                Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: Image.network(
                                    alignment: Alignment.center,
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
          ),

        );
      },
    );
  }
}