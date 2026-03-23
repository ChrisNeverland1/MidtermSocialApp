import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:socmedgroup/pages/auth_wrapper.dart';
// import 'package:socmedgroup/pages/login_page.dart';



class RegisterPage extends StatefulWidget{
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController nameController = TextEditingController();


  Future registerUser() async {
    final String email = emailController.text.trim().toLowerCase();
    final String password = passwordController.text.trim().toLowerCase();
    final String name = nameController.text.trim();
    const String defaultPic = "https://t4.ftcdn.net/jpg/07/03/86/11/360_F_703861114_7YxIPnoH8NfmbyEffOziaXy0EO1NpRHD.jpg";
    const String defaultCover = "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQEHGJUumpyKnKS8ZFVqAsplrqgvkLGxNk8Xg&s";



    try {
      UserCredential userCredential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      User? user = userCredential.user;

      if (user != null) {
        // 2. Update Firebase Auth Profile (DisplayName and PhotoURL)
        await user.updateDisplayName(name);
        await user.updatePhotoURL(defaultPic);

      // String uid = FirebaseAuth.instance.currentUser!.uid;


        await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
          'name': name,
          'name_lowercase': name.toLowerCase(),
          'email': email,
          'bio': 'hello',
          'uid': user.uid,
          'profilePic': defaultPic,
          'coverPhoto': defaultCover,
          'createdAt': FieldValue.serverTimestamp(), // Better than DateTime.now() for sync
        });

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Registered Successfully")));

      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (context) => AuthWrapper()));
      }
    } on FirebaseAuthException catch (e) {
      String message = "";

      if (e.code == "email-already-in-use") {
        message = "Email Already Exist!";
      }
      else if (e.code == "invalid-email") {
        message = "Invalid Email";
      }
      else if (e.code == "weak-password") {
        message = "Password must be 6 characters above";
      }
      else {
        message = e.message ?? "Registration Failed";
      }

      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(message)));
    }

  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Registration"),

      ),
      body: Padding(
          padding: EdgeInsetsGeometry.all(20),
          child: Column(
            children: [
              TextField(
                controller: emailController,
                decoration: InputDecoration(
                  labelText: "Email"
                ),
              ),
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                    labelText: "UserName"
                ),
              ),
              TextField(
                controller: passwordController,
                decoration: InputDecoration(
                    labelText: "Password"
                ),
              ),


              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [

                  // TextButton(
                  //     onPressed: () {
                  //       Navigator.pop(context);
                  //     },
                  //     child: Text("Already have an Account?")
                  // ),
                  ElevatedButton(
                      onPressed: registerUser,
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red[900],
                          foregroundColor: Colors.white
                      ),
                      child: Text("REGISTER")
                  ),

                ],
              )

            ],

      ),
      ),
    );
  }


}



//
// class RegisterPage extends StatefulWidget{
//   const RegisterPage({super.key});
//
//   @override
//   _RegisterPageState createState() => _RegisterPageState();
// }
//
// class _RegisterPageState extends State<RegisterPage> {
//   TextEditingController emailController = TextEditingController();
//   TextEditingController passwordController = TextEditingController();
//
//   Future registerUser() async {
//     try {
//       await FirebaseAuth.instance.createUserWithEmailAndPassword(
//           email: emailController.text.trim(),
//           password: passwordController.text.trim(),
//       );
//       ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Registration Successful'))
//       );
//       Navigator.pop(context);
//
//
//     } on FirebaseAuthException catch (e) {
//         String message = "";
//
//         if (e.code == "weak-password") {
//           message = "Password must be at least 6 characters";
//         }
//         else if (e.code == "email-already-in-use") {
//           message = "Email already registered";
//         }
//         else if (e.code == "invalid-email") {
//           message = "Invalid email format";
//         }
//         else {
//           message = e.message ?? "Registration failed";
//         }
//
//         ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(content: Text(message))
//         );
//
//
//
//     }
//
//     // catch(e) {
//     //
//     //   print(e);
//     //
//     //   ScaffoldMessenger.of(context).showSnackBar(
//     //     SnackBar(content: Text(e.toString()))
//     //   );
//     // }
//   }  @override
//   Widget build(BuildContext context) {
//
//     return Scaffold(
//
//       appBar: AppBar(
//         title: Text("Registration System"),
//       ),
//
//       body: Padding(
//         padding: EdgeInsets.all(20),
//
//
//         child: Column(
//
//           children: [
//
//             TextField(
//               controller: emailController,
//               decoration: InputDecoration(
//                 labelText: "Email",
//               ),
//             ),
//
//             TextField(
//               controller: passwordController,
//               obscureText: true,
//               decoration: InputDecoration(
//                 labelText: "Password",
//               ),
//             ),
//
//             SizedBox(height: 20),
//
//             ElevatedButton(
//               onPressed: registerUser,
//               child: Text("Register"),
//             ),
//
//             TextButton(
//               onPressed: (){
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context) => LoginPage()),
//                 );
//               },
//               child: Text("Already have an account?"),
//             )
//
//           ],
//         ),
//       ),
//     );
//   }
// }



