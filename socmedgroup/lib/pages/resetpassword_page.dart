import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'register_page.dart';


final FirebaseAuth uath = FirebaseAuth.instance;



class ResetPassword extends StatefulWidget {
  const ResetPassword({super.key});
  @override
  State<ResetPassword> createState() => ResetPasswordState();
}

class ResetPasswordState extends State<ResetPassword>{
  final TextEditingController emailController = TextEditingController();


  final FirebaseAuth auth = FirebaseAuth.instance;
   // Get this from a TextField


  Future<void> sendPasswordReset() async {
    final String userEmail = emailController.text.trim();
    try {
      await auth.sendPasswordResetEmail(email: userEmail);

      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Password reset Email sent.')));

      // auth.confirmPasswordReset(code: code, newPassword: newPassword)
    }
    on FirebaseAuthException catch(e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('ERROR: ${e.message}  ')));
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Reset Password"),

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

            SizedBox(
                height: 20
            ),

            ElevatedButton(
                onPressed: sendPasswordReset,
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red[900],
                    foregroundColor: Colors.white70
                ),
                child: Text("Send Email")
            ),
            // TextButton(
            //     onPressed: () {
            //       Navigator.push(
            //           context,
            //           MaterialPageRoute(builder: (context) => RegisterPage()));
            //     }, child: Text("Create Account?"))
          ],
        ),
      ),
    );
  }



}