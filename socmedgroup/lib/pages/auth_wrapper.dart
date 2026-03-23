import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:socmedgroup/pages/home_page.dart';
import 'package:socmedgroup/pages/login_page.dart';



class AuthWrapper extends StatelessWidget{
  const AuthWrapper({super.key});


  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {

        //IF CONNECTION FROM FIREBASE HAS NOT ESTABLISHED YET
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Scaffold(body: Center(child: CircularProgressIndicator(),),);
        }
        //UF INSTANCE/STATE OF USER IS SIGNED IN
        if (snapshot.hasData) {
          return HomePage();
        }
        //IF NOT RETURN TO LOGIN PAGE TI SIGN IN
        return LoginPage();

      },
    );
  }
}
