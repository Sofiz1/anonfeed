import 'package:cloud_firestore/cloud_firestore.dart';

class CommentModel {
  final String commentId;
  final String postId;
  final String userId;
  final String username;
  final String commentText;
  final DateTime createdAt;

  CommentModel({
    required this.commentId,
    required this.postId,
    required this.userId,
    required this.username,
    required this.commentText,
    required this.createdAt,
  });

  // Convert to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'comment_id': commentId,
      'post_id': postId,
      'user_id': userId,
      'username': username,
      'comment_text': commentText,
      'created_at': Timestamp.fromDate(createdAt),
    };
  }

  // Create from Firestore document
  factory CommentModel.fromMap(Map<String, dynamic> map) {
    return CommentModel(
      commentId: map['comment_id'] ?? '',
      postId: map['post_id'] ?? '',
      userId: map['user_id'] ?? '',
      username: map['username'] ?? '',
      commentText: map['comment_text'] ?? '',
      createdAt: (map['created_at'] as Timestamp).toDate(),
    );
  }

  // Create from Firebase document snapshot
  factory CommentModel.fromSnapshot(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return CommentModel.fromMap(data);
  }
}
