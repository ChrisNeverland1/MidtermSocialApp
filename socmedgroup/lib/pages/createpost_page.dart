import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:socmedgroup/service/create_post.dart';



class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});

  @override
  State<CreatePostScreen> createState() => _CreatePostScreen();
}
class _CreatePostScreen extends State<CreatePostScreen> {
  final TextEditingController _postController = TextEditingController();
  final TextEditingController _urlController = TextEditingController();
  bool _isLoading = false;
  String selectedMood = "Happy";

  Future<void> _handlePost() async {
    if (_postController.text.trim().isEmpty && _urlController.text.trim().isEmpty)return;

    setState(() => _isLoading = true);

    try {
      String urlText = _urlController.text.trim();

      await createPost(
        _postController.text.trim(),
        urlText.isEmpty ? null : urlText,
        selectedMood
      );
      _postController.clear();
      _urlController.clear();
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Post Shared')));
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
      appBar: AppBar(title: Text("Create Post")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _postController,
              maxLines: null, // Make it a big box
              decoration: InputDecoration(
                hintText: "What's on your mind?",
                border: OutlineInputBorder(),
              ),
            ),
            Divider(),
            TextField(
              controller: _urlController,
              maxLines: null, // Make it a big box
              decoration: InputDecoration(
                hintText: "Add Photo?",
                border: OutlineInputBorder(),
              ),
            ),
            Divider(),

            // Row(
            //   spacing: 10,
            //   mainAxisAlignment: MainAxisAlignment.center,
            //   children: [
            //     Text('Choose your mood'),
            //
            //     DropdownButton<String>(
            //       padding: EdgeInsets.symmetric(horizontal: 5),
            //       value: selectedMood,
            //       items: ["Happy", "Calm", "Energetic", "Sad", "Romantic", "Angry"]
            //           .map(
            //               (mood) => DropdownMenuItem(
            //             value: mood,
            //             child: Text(mood),
            //           )
            //       )
            //           .toList(),
            //
            //       onChanged: (value) {
            //         setState(() {
            //           selectedMood = value!;
            //         });
            //       },
            //     ),
            //   ],
            // ),

            DropdownButton<String>(
              padding: EdgeInsets.symmetric(horizontal: 5),
              value: selectedMood,
              items: ["Happy", "Calm", "Energetic", "Sad", "Romantic", "Angry"]
                  .map(
                      (mood) => DropdownMenuItem(
                    value: mood,
                    child: Text(mood),
                  )
              )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selectedMood = value!;
                  return;
                });
              },

            ),

            // Padding(
            //   padding: EdgeInsetsGeometry.all(5),
            //   child: Row(
            //     children: [
            //       IconButton(
            //           onPressed: onPressed,
            //           icon: Icon(Icons.)
            //       ),
            //     ],
            //   ),
            // ),
            SizedBox(height: 20),
            _isLoading
                ? CircularProgressIndicator()
                : ElevatedButton(
              onPressed: _handlePost,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red[900],
                foregroundColor: Colors.white
              ),
              child: Text("Post Now"),
            ),
          ],
        ),
      ),
    );
  }
}