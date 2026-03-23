import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:socmedgroup/pages/auth_wrapper.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'register_page.dart';
import 'home_page.dart';
import 'resetpassword_page.dart';





class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  Future loginUser() async {
    try {
      // 1. Standard Login
      UserCredential userCredential = await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: emailController.text.trim(),
          password: passwordController.text.trim()
      );

      String uid = userCredential.user!.uid;

      // 2. The "Profile Check" Step
      // We fetch the document manually one time using .get()
      DocumentSnapshot userDoc = await FirebaseFirestore.instance.collection('users').doc(uid).get();

      if (userDoc.exists) {
        // Profile exists! Go to Home
        Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => HomePage()));
      } else {
        // Profile is missing! Go to Profile Setup
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Please complete your profile first.')));
        Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => RegisterPage())); // Your Profile Screen
      }

    } on FirebaseAuthException catch(e) {
      String message = "";

      if (e.code == "invalid-credential") {
        message = "Invalid Email or Password";
      }
      else if (e.code == "user-not-found") {
        message = "User Not Found";
      }
      else if (e.code == "wrong-password") {
        message = "Wrong Password";
      }
      else {
        message = e.message ??"Login Failed";
      }

      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(message)));

    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Login"),

      ),
      body: Padding(
          padding: EdgeInsetsGeometry.all(20),

          child: Column(
            children: [
              TextField(
                controller: emailController,
                decoration: InputDecoration(
                  labelText: "Email"
                )
              ),
              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: "Password"
                ),
              ),
              SizedBox(
                  height: 20
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  TextButton(
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => RegisterPage()));
                      }, child: Text("Create Account?")
                  ),
                  TextButton(
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => ResetPassword()));
                      }, child: Text("Forgot Password?")
                  ),
                  ElevatedButton(
                    onPressed: loginUser,
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red[900],
                        foregroundColor: Colors.white70
                    ),
                    child: Text("LOGIN"),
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
// class LoginPage extends StatefulWidget {
//   const LoginPage({super.key});
//
//   @override
//   _LoginPageState createState() => _LoginPageState();
// }
//
// class _LoginPageState extends State<LoginPage> {
//
//   TextEditingController emailController = TextEditingController();
//   TextEditingController passwordController = TextEditingController();
//
//   Future loginUser() async {
//
//     try {
//
//       await FirebaseAuth.instance.signInWithEmailAndPassword(
//         email: emailController.text.trim(),
//         password: passwordController.text.trim(),
//       );
//
//       ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text("Login Success"))
//       );
//       Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (context) => HomePage()
//           )
//       );
//
//     } catch(e){
//
//       ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text("Login Failed"))
//       );
//
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//
//     return Scaffold(
//
//       appBar: AppBar(
//         title: Text("Login System"),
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
//               onPressed: loginUser,
//               child: Text("LOGIN"),
//             ),
//
//             TextButton(
//               onPressed: (){
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context) => RegisterPage()),
//                 );
//               },
//               child: Text("Create Account"),
//             )
//
//           ],
//         ),
//       ),
//     );
//   }
// }