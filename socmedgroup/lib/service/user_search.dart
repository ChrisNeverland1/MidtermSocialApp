import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../pages/friend_page.dart';


class UserSearchDelegate extends SearchDelegate {
  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(icon: Icon(Icons.clear), onPressed: () => query = ''),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: Icon(Icons.arrow_back),
      onPressed: () => close(context, null),
    );
  }

  @override
  Widget buildResults(BuildContext context) => _buildSearchResults();

  @override
  Widget buildSuggestions(BuildContext context) => _buildSearchResults();

  Widget _buildSearchResults() {
    if (query.isEmpty) return Center(child: Text("Search for users..."));

    return StreamBuilder<QuerySnapshot>(
      // We use the "starts with" range query trick here
      stream: FirebaseFirestore.instance
          .collection('users')
          .where('name_lowercase', isGreaterThanOrEqualTo: query)
          .where('name_lowercase', isLessThanOrEqualTo: query + '\uf8ff')
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return Center(child: CircularProgressIndicator(color: Colors.red[800],));

        var results = snapshot.data!.docs;

        if (results.isEmpty) {
          return Center(child: Text('No User Found'),);
        }
        // print(results.asMap());

        return ListView.builder(
          itemCount: results.length,
          itemBuilder: (context, index) {
            var user = results[index].data() as Map<String, dynamic>;

            // print(user);

            return ListTile(
              leading: CircleAvatar(backgroundImage: NetworkImage(user['profilePic'] ?? "")),
              title: Text(user['name']),
              subtitle: Text('$index'),

              onTap: () {
                String selectedUid = results[index].id;
                // print(selectedUid);

                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => FriendProfilePage(uid: selectedUid)));

                // Navigate to their profile
              },
            );
          },
        );
      },
    );
  }
}