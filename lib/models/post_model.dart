import 'package:cloud_firestore/cloud_firestore.dart';

class PostModel {
  final String postId;
  final String userId;
  final String username;
  final String contentText;
  final String imageUrl;
  final List<String> hashtags;
  final DateTime createdAt;
  final int likesCount;
  final int commentsCount;

  PostModel({
    required this.postId,
    required this.userId,
    required this.username,
    required this.contentText,
    this.imageUrl = '',
    this.hashtags = const [],
    required this.createdAt,
    this.likesCount = 0,
    this.commentsCount = 0,
  });

  // Convert to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'post_id': postId,
      'user_id': userId,
      'username': username,
      'content_text': contentText,
      'image_url': imageUrl,
      'hashtags': hashtags,
      'created_at': Timestamp.fromDate(createdAt),
      'likes_count': likesCount,
      'comments_count': commentsCount,
    };
  }

  // Create from Firestore document
  factory PostModel.fromMap(Map<String, dynamic> map) {
    // Ensure likes_count and comments_count exist and are non-negative
    int likesCount = map['likes_count'] ?? 0;
    int commentsCount = map['comments_count'] ?? 0;
    
    // Ensure counts are never negative
    if (likesCount < 0) likesCount = 0;
    if (commentsCount < 0) commentsCount = 0;
    
    return PostModel(
      postId: map['post_id'] ?? '',
      userId: map['user_id'] ?? '',
      username: map['username'] ?? '',
      contentText: map['content_text'] ?? '',
      imageUrl: map['image_url'] ?? '',
      hashtags: List<String>.from(map['hashtags'] ?? []),
      createdAt: (map['created_at'] as Timestamp).toDate(),
      likesCount: likesCount,
      commentsCount: commentsCount,
    );
  }

  // Create from Firebase document snapshot
  factory PostModel.fromSnapshot(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return PostModel.fromMap(data);
  }

  // CopyWith method for updating counts
  PostModel copyWith({int? likesCount, int? commentsCount}) {
    return PostModel(
      postId: postId,
      userId: userId,
      username: username,
      contentText: contentText,
      imageUrl: imageUrl,
      hashtags: hashtags,
      createdAt: createdAt,
      likesCount: likesCount ?? this.likesCount,
      commentsCount: commentsCount ?? this.commentsCount,
    );
  }
}
