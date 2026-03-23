import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:socmedgroup/pages/auth_wrapper.dart';
import 'firebase_options.dart';
import 'pages/login_page.dart';


void main() async {
  //BINDING LAYER, CONNECTION BETWEEN FLUTTER AND PLATFORM(IOS,ANDROID)
  WidgetsFlutterBinding.ensureInitialized();


  //FLUTTERFIRE CONFIGURATION THE CONNECTION OF FLUTTER AND FIREBASE PROJECT
  await Firebase.initializeApp(
    //CONFIGURATION DEFENDS ON PLATFORM USED
    options: DefaultFirebaseOptions.currentPlatform
  );
  //TO START FLUTTER ENGINE AND ATTACHES THE ROOT WIDGET
  runApp(MyApp());

}
//THE ROOT WIDGET
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Social App',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.grey[200],
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.red[900],
          foregroundColor: Colors.white,
          elevation: 200,
        )
      ),
      debugShowCheckedModeBanner: false,
      home: AuthWrapper(),

    );
  }

}











//
// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//
//   await Firebase.initializeApp(
//     options: DefaultFirebaseOptions.currentPlatform,
//   );
//
//   runApp(MyApp());
//
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: LoginPage(),
//     );
//   }
// }