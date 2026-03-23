//
// Widget buildPost(String title) {
//   return Container(
//     margin: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//     padding: EdgeInsets.all(16),
//     decoration: BoxDecoration(
//       color: Colors.grey[900],
//       borderRadius: BorderRadius.circular(10),
//     ),
//     child: Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(title,
//             style: TextStyle(color: Colors.white, fontSize: 18)),
//         SizedBox(height: 10),
//         Text("Sample post content",
//             style: TextStyle(color: Colors.white70)),
//       ],
//     ),
//   );
// }


//   return Scaffold(
//     appBar: AppBar(title: Text("")),
//
//     body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: StreamBuilder<DocumentSnapshot>(
//           stream: FirebaseFirestore.instance.collection('users').doc(uid).snapshots(),
//           builder: (context, snapshot){
//             if (snapshot.connectionState == ConnectionState.waiting) {
//               return Center(child: CircularProgressIndicator(),);
//             }
//
//             Map<String, dynamic> userData = {};
//             if (snapshot.hasData && snapshot.data!.exists) {
//
//
//               userData = snapshot.data!.data() as Map<String, dynamic>;
//
//               print(userData['uid']);
//               print(userData.keys);
//               print(uid);
//
//               nameController.text = userData['name'] ?? "";
//               bioController.text = userData['bio'] ?? "";
//
//             }
//
//             // if (!snapshot.hasData || !snapshot.data!.exists) {
//             //   return Center(child: Text("Create your Profile"),
//             //   );
//             // }
//
//
//
//
//             return Column(
//               children: [
//                 TextField(
//                   controller: nameController,
//                   decoration: InputDecoration(
//                       labelText: "Full Name"
//                   ),
//                 ),
//                 TextField(
//                   controller: bioController,
//                   decoration: InputDecoration(
//                       labelText: "Bio"
//                   ),
//                 ),
//                 SizedBox(height: 20),
//                 ElevatedButton(
//                     onPressed: saveProfile,
//                     child: Text(
//                         "Save Profile"
//                     )
//                 ),
//                 if (!snapshot.data!.exists)
//                   Padding(
//                     padding: const EdgeInsets.only(top: 10),
//                     child: Text("No profile found. Please create one!", style: TextStyle(color: Colors.red)),
//                   ),
//               ],
//             );
//           },
//         )
//
//       // padding: EdgeInsets.all(20),
//       //
//       // child: Column(
//       //   children: [
//       //
//       //     TextField(
//       //       controller: idController,
//       //       decoration: InputDecoration(labelText: "Employee ID"),
//       //     ),
//       //
//       //     TextField(
//       //       controller: nameController,
//       //       decoration: InputDecoration(labelText: "Name"),
//       //     ),
//       //
//       //     TextField(
//       //       controller: salaryController,
//       //       decoration: InputDecoration(labelText: "Salary"),
//       //     ),
//       //
//       //     SizedBox(height: 20),
//       //
//       //     Row(
//       //       mainAxisAlignment: MainAxisAlignment.spaceAround,
//       //       children: [
//       //         ElevatedButton(onPressed: addEmployee, child: Text("INSERT")),
//       //       ],
//       //     ),
//       //
//       //     SizedBox(height: 20),
//       //
//       //     Expanded(
//       //
//       //
//       //
//       //             // child: StreamBuilder(
//       //             //   stream: db.collection("employees").snapshots(),
//       //             //   builder: (context, snapshot){
//       //             //
//       //             //     // 1. Check for errors (Internet down, wrong permissions)
//       //             //     if (snapshot.hasError) return Text("Error!");
//       //             //
//       //             //     // 2. Check if still connecting (The "Gap")
//       //             //     if (snapshot.connectionState == ConnectionState.waiting) {
//       //             //       return CircularProgressIndicator();
//       //             //     }
//       //             //
//       //             //     // if (!snapshot.hasData){
//       //             //     //   return Center(child: CircularProgressIndicator());
//       //             //     // }
//       //             //
//       //             //     // 3. We have data! (Even if it's an empty list)
//       //             //     var docs = snapshot.data!.docs;
//       //             //
//       //             //     // 4. Check if the list is actually empty
//       //             //     if (docs.isEmpty) {
//       //             //       return Center(child: Text("No employees found. Add one!", style: TextStyle(color: Colors.black)));
//       //             //     }
//       //             //
//       //             //     return ListView.builder(
//       //             //       itemCount: docs.length,
//       //             //       itemBuilder: (context, index){
//       //             //
//       //             //         var doc = docs[index];
//       //             //         var employee = doc.data();
//       //             //
//       //             //         return ListTile(
//       //             //
//       //             //           leading: Icon(Icons.person_outlined),
//       //             //           title: Text("${employee['name']} (${employee['id']})"),
//       //             //           subtitle: Text("Salary: ${employee['salary']}"),
//       //             //           trailing: Row(
//       //             //             mainAxisSize: MainAxisSize.min,
//       //             //             children: [
//       //             //
//       //             //               // UPDATE BUTTON
//       //             //               IconButton(
//       //             //                 icon: Icon(Icons.edit, color: Colors.blue),
//       //             //                 onPressed: () {
//       //             //                   idController.text = employee["id"];
//       //             //                   nameController.text = employee["name"];
//       //             //                   salaryController.text = employee["salary"];
//       //             //                   updateEmployee(doc.id);
//       //             //                 },
//       //             //               ),
//       //             //
//       //             //               // DELETE BUTTON
//       //             //               IconButton(
//       //             //                 icon: Icon(Icons.delete, color: Colors.red),
//       //             //                 onPressed: () {
//       //             //                   deleteEmployee(doc.id);
//       //             //                 },
//       //             //               ),
//       //             //
//       //             //             ],
//       //             //           ),
//       //             //         );
//       //             //       },
//       //             //     );
//       //             //
//       //             //   },
//       //             // ),
//       //     ),
//       //   ],
//       // ),
//     ),
//   );







//
//
//
//
//
//
//
//
//
//
//
// // -----------------------------------------------------------
// // INSERT EMPLOYEE (Equivalent to your Python add() function)
// // -----------------------------------------------------------
// Future addEmployee() async {
//   try {
//     await db.collection("employees").add({
//       "id": idController.text.trim(),
//       "name": nameController.text.trim(),
//       "salary": salaryController.text.trim(),
//     });
//
//     ScaffoldMessenger.of(context)
//         .showSnackBar(SnackBar(content: Text("Employee Added")));
//
//     clearFields();
//   } catch (e) {
//     ScaffoldMessenger.of(context)
//         .showSnackBar(SnackBar(content: Text("Failed to Add: $e")));
//   }
// }
//
// // -----------------------------------------------------------
// // UPDATE EMPLOYEE (Equivalent to update() in Python)
// // -----------------------------------------------------------
// Future updateEmployee(String docID) async {
//   try {
//     await db.collection("employees").doc(docID).update({
//       "name": nameController.text.trim(),
//       "salary": salaryController.text.trim(),
//     });
//
//     ScaffoldMessenger.of(context)
//         .showSnackBar(SnackBar(content: Text("Employee Updated")));
//
//     clearFields();
//   } catch (e) {
//     ScaffoldMessenger.of(context)
//         .showSnackBar(SnackBar(content: Text("Failed to Update: $e")));
//   }
// }
//
// // -----------------------------------------------------------
// // DELETE EMPLOYEE (Equivalent to delete() in Python)
// // -----------------------------------------------------------
// Future deleteEmployee(String docID) async {
//   try {
//     await db.collection("employees").doc(docID).delete();
//
//     ScaffoldMessenger.of(context)
//         .showSnackBar(SnackBar(content: Text("Employee Deleted")));
//
//     clearFields();
//   } catch (e) {
//     ScaffoldMessenger.of(context)
//         .showSnackBar(SnackBar(content: Text("Failed to Delete: $e")));
//   }
// }
//
// // -----------------------------------------------------------
// // CLEAR INPUTS (Same as clear_fields() in your Python)
// // -----------------------------------------------------------





// While loading the name/pic, show a placeholder row

// if (!userSnapshot.hasData) {
//   return ListTile(
//       title: Text("Loading..."),
//       subtitle: Text("Loading Post..."),
//       // subtitle: Text(postData['content'])
//   );
// }









