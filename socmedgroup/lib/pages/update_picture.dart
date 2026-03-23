import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:socmedgroup/service/update_picture.dart';





class UpdatePicture extends StatefulWidget {
  const UpdatePicture({super.key});

  @override
  UpdatePictureState createState() => UpdatePictureState();
}
class UpdatePictureState extends State<UpdatePicture> {
  final TextEditingController pictureController = TextEditingController();
  bool _isLoading = false;

  Future<void> _handlePicture() async {
    if (pictureController.text.trim().isEmpty)return;

    setState(() => _isLoading = true);

    try {
      await updatePicture(pictureController.text.trim());
      pictureController.clear();
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Profile Photo Updated')));
    }
    catch(e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error $e')));
    }
    finally {
      setState(() => _isLoading = false);
    }

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Update Profile Picture")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: pictureController,
              maxLines: 5, // Make it a big box
              decoration: InputDecoration(
                hintText: "Paste your URL here?",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            _isLoading
                ? CircularProgressIndicator()
                : ElevatedButton(
              onPressed: _handlePicture,
              child: Text("Update Now"),
            ),
          ],
        ),
      ),
    );
  }
}


class UpdateCover extends StatefulWidget {
  const UpdateCover({super.key});

  @override
  UpdateCoverState createState() => UpdateCoverState();
}
class UpdateCoverState extends State<UpdateCover> {
  final TextEditingController coverController = TextEditingController();
  bool _isLoading = false;

  Future<void> _handleCover() async {
    if (coverController.text.trim().isEmpty)return;

    setState(() => _isLoading = true);

    try {
      await updateCover(coverController.text.trim());
      coverController.clear();
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Cover Photo Updated')));
    }
    catch(e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error $e')));
    }
    finally {
      setState(() => _isLoading = false);
    }

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Update Cover Photo")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: coverController,
              maxLines: 5, // Make it a big box
              decoration: InputDecoration(
                hintText: "Paste your URL here?",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            _isLoading
                ? CircularProgressIndicator()
                : ElevatedButton(
              onPressed: _handleCover,
              child: Text("Update Now"),
            ),
          ],
        ),
      ),
    );
  }
}