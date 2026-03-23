
import 'package:cloud_firestore/cloud_firestore.dart';

String formatTimeAgo(dynamic timestamp) {
  if (timestamp == null) return "Just now"; // Safety check for new posts

  // 1. Convert Firebase Timestamp to Dart DateTime
  DateTime postDate = (timestamp as Timestamp).toDate();
  DateTime now = DateTime.now();
  Duration difference = now.difference(postDate);

  // 2. Logic to decide what text to show
  if (difference.inDays > 365) return "${(difference.inDays / 365).floor()}y ago";
  if (difference.inDays > 30) return "${(difference.inDays / 30).floor()}mo ago";
  if (difference.inDays > 0) return "${difference.inDays}d ago";
  if (difference.inHours > 0) return "${difference.inHours}h ago";
  if (difference.inMinutes > 0) return "${difference.inMinutes}m ago";

  return "Just now";
}
