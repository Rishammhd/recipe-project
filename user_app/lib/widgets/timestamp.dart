import 'package:cloud_firestore/cloud_firestore.dart';

String timeago(Timestamp timestamp) {
  final date = timestamp.toDate();
  final diff = DateTime.now().difference(date);
  if (diff.inMinutes < 1) return 'Just now';
  if (diff.inMinutes < 60) return '${diff.inMinutes} min ago';
  if (diff.inHours < 24) return '${diff.inHours} hrs ago';
  if (diff.inDays < 7) return '${diff.inDays} days ago';
  return '${date.day}/${date.month}/${date.year}';
}

String times(Timestamp timestamp) {
  final date = timestamp.toDate();
  final diff = DateTime.now().difference(date);
  if (diff.inMinutes < 1) return 'Just now';
  if (diff.inMinutes < 60) return '${diff.inMinutes} min ago';
  if (diff.inHours < 24) return '${diff.inHours} hrs';
  if (diff.inDays < 7) return '${diff.inDays} days';
  return '${date.day}/${date.month}/${date.year}';
}
