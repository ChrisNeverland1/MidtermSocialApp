import 'package:flutter/material.dart';
import 'package:socmedgroup/wrapper/user_wrapper.dart';
import 'package:firebase_auth/firebase_auth.dart';


class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});
  @override
  State<EditProfilePage> createState() => EditProfilePageState();
}
class EditProfilePageState extends State<EditProfilePage>{
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController currentPasswordController = TextEditingController();
  final TextEditingController nameController = TextEditingController(text: FirebaseAuth.instance.currentUser?.displayName ?? "USER");


// 2. The updated function structure
  Future<void> updatePasswordLoggedIn() async {

    final String currentPassword = currentPasswordController.text.trim();
    final String newPassword = newPasswordController.text.trim().toLowerCase();
    final String name = nameController.text.trim();


    final User? user = FirebaseAuth.instance.currentUser;

     // String? name = user?.displayName;

    if (user != null && user.email != null) {
      try {
        // Re-authenticate first (Required for sensitive changes)
        AuthCredential credential = EmailAuthProvider.credential(
          email: user.email!,
          password: currentPassword,
        );

        await user.reauthenticateWithCredential(credential);

        await user.updateDisplayName(name);

        // Now update the password
        await user.updatePassword(newPassword);

        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Profile Updated successfully!'))
        );

        // Clear fields after success
        currentPasswordController.clear();
        newPasswordController.clear();

      } on FirebaseAuthException catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('ERROR: ${e.message}'))
        );
      }
    }
  }




  @override
  Widget build(BuildContext context) {
    return UserDataWrapper(
        builder: (context, userData) {
          return Scaffold(
            appBar: AppBar(
              title: Text('Settings'),
            ),
            body: Padding(padding: EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              // crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(
                      labelText: 'Username'
                  ),
                ),

                TextField(
                  controller: currentPasswordController,
                  decoration: InputDecoration(
                      labelText: 'Current Password'
                  ),
                ),
                TextField(
                  controller: newPasswordController,
                  decoration: InputDecoration(
                      labelText: 'New Password'
                  ),
                ),
                SizedBox(height: 20,),
                ElevatedButton(
                  onPressed: updatePasswordLoggedIn,
                  child: const Text("Update Profile"),
                ),

              ],
            ),
            )
          );
        },
    );
  }

}