import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';
import '../models/post_model.dart';
import '../models/comment_model.dart';

class DatabaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final Uuid _uuid = const Uuid();

  // Create a post
  Future<bool> createPost({
    required String userId,
    required String username,
    required String contentText,
    String imageUrl = '',
    List<String> hashtags = const [],
  }) async {
    try {
      final postId = _uuid.v4();
      final post = PostModel(
        postId: postId,
        userId: userId,
        username: username,
        contentText: contentText,
        imageUrl: imageUrl,
        hashtags: hashtags,
        createdAt: DateTime.now(),
      );

      await _firestore.collection('posts').doc(postId).set(post.toMap());
      return true;
    } catch (e) {
      print('Error creating post: $e');
      return false;
    }
  }

  // Get all posts (newest first)
  Stream<List<PostModel>> getPosts() {
    return _firestore
        .collection('posts')
        .orderBy('created_at', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => PostModel.fromSnapshot(doc))
            .toList());
  }

  // Get posts by user
  Stream<List<PostModel>> getUserPosts(String userId) {
    // Get all posts and filter by user_id (avoids composite index requirement)
    return _firestore
        .collection('posts')
        .orderBy('created_at', descending: true)
        .snapshots()
        .map(
          (snapshot) {
            final allPosts = snapshot.docs
                .map((doc) => PostModel.fromSnapshot(doc))
                .toList();
            // Filter by user_id
            return allPosts.where((post) => post.userId == userId).toList();
          },
        );
  }

  // Search posts
  Future<List<PostModel>> searchPosts(String query) async {
    try {
      final snapshot = await _firestore
          .collection('posts')
          .orderBy('created_at', descending: true)
          .get();

      final allPosts = snapshot.docs
          .map((doc) => PostModel.fromSnapshot(doc))
          .toList();

      // Filter posts by search query
      final filteredPosts = allPosts.where((post) {
        final lowerQuery = query.toLowerCase();
        return post.contentText.toLowerCase().contains(lowerQuery) ||
            post.username.toLowerCase().contains(lowerQuery) ||
            post.hashtags.any((tag) => tag.toLowerCase().contains(lowerQuery));
      }).toList();

      return filteredPosts;
    } catch (e) {
      print('Error searching posts: $e');
      return [];
    }
  }

  // Delete post
  Future<bool> deletePost(String postId) async {
    try {
      await _firestore.collection('posts').doc(postId).delete();
      // Also delete all comments and likes related to this post
      await deletePostComments(postId);
      await deletePostLikes(postId);
      return true;
    } catch (e) {
      print('Error deleting post: $e');
      return false;
    }
  }

  // Like a post
  Future<bool> likePost(String postId, String userId) async {
    try {
      // First, ensure the post has a likes_count field
      final postDoc = await _firestore.collection('posts').doc(postId).get();
      if (postDoc.exists && postDoc.data()?['likes_count'] == null) {
        await _firestore.collection('posts').doc(postId).update({
          'likes_count': 0,
        });
      }

      final likeRef = _firestore
          .collection('likes')
          .doc(postId)
          .collection('userLikes')
          .doc(userId);

      final likeDoc = await likeRef.get();

      if (likeDoc.exists) {
        // Unlike - delete and decrement count
        await _firestore.collection('posts').doc(postId).update({
          'likes_count': FieldValue.increment(-1),
        });
        await likeRef.delete();
      } else {
        // Like - set like record and increment count
        await likeRef.set({'liked_at': FieldValue.serverTimestamp()});
        await _firestore.collection('posts').doc(postId).update({
          'likes_count': FieldValue.increment(1),
        });
      }
      return true;
    } catch (e) {
      print('Error liking post: $e');
      return false;
    }
  }

  // Check if user liked a post
  Future<bool> hasUserLikedPost(String postId, String userId) async {
    try {
      final doc = await _firestore
          .collection('likes')
          .doc(postId)
          .collection('userLikes')
          .doc(userId)
          .get();
      return doc.exists;
    } catch (e) {
      print('Error checking like status: $e');
      return false;
    }
  }

  // Delete all likes for a post
  Future<void> deletePostLikes(String postId) async {
    try {
      final likesSnapshot = await _firestore
          .collection('likes')
          .doc(postId)
          .collection('userLikes')
          .get();

      for (var doc in likesSnapshot.docs) {
        await doc.reference.delete();
      }
    } catch (e) {
      print('Error deleting post likes: $e');
    }
  }

  // Add a comment
  Future<bool> addComment({
    required String postId,
    required String userId,
    required String username,
    required String commentText,
  }) async {
    try {
      final commentId = _uuid.v4();
      final comment = CommentModel(
        commentId: commentId,
        postId: postId,
        userId: userId,
        username: username,
        commentText: commentText,
        createdAt: DateTime.now(),
      );

      // Verify post exists first
      final postRef = _firestore.collection('posts').doc(postId);
      final postDoc = await postRef.get();
      
      if (!postDoc.exists) {
        print('Error: Post does not exist');
        return false;
      }

      // Add the comment first (this should always work)
      await _firestore
          .collection('comments')
          .doc(postId)
          .collection('postComments')
          .doc(commentId)
          .set(comment.toMap());

      // Update comments count - always sync from actual comments to ensure accuracy
      try {
        // Count actual comments (including the one we just added)
        final commentsSnapshot = await _firestore
            .collection('comments')
            .doc(postId)
            .collection('postComments')
            .get();
        final actualCount = commentsSnapshot.docs.length;
        
        // Update the count with the actual value
        await postRef.update({
          'comments_count': actualCount >= 0 ? actualCount : 0,
        });
      } catch (e) {
        print('Warning: Failed to update comments_count: $e');
        // Comment was already created, so we continue
        // The count will be fixed when the post is loaded next time
      }

      return true;
    } catch (e, stackTrace) {
      print('Error adding comment: $e');
      print('Stack trace: $stackTrace');
      return false;
    }
  }

  // Get comments for a post
  Stream<List<CommentModel>> getComments(String postId) {
    return _firestore
        .collection('comments')
        .doc(postId)
        .collection('postComments')
        .orderBy('created_at', descending: false)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => CommentModel.fromSnapshot(doc))
              .toList(),
        );
  }

  // Delete a comment
  Future<bool> deleteComment(String postId, String commentId) async {
    try {
      // Delete the comment first
      await _firestore
          .collection('comments')
          .doc(postId)
          .collection('postComments')
          .doc(commentId)
          .delete();

      // Update comments count
      final postRef = _firestore.collection('posts').doc(postId);
      final postDoc = await postRef.get();
      
      if (!postDoc.exists) {
        return true; // Post already deleted
      }

      final data = postDoc.data();
      final currentCount = data?['comments_count'] as num?;
      
      if (currentCount == null || currentCount <= 0) {
        // Field doesn't exist or is 0/negative - sync from actual comment count
        final commentsSnapshot = await _firestore
            .collection('comments')
            .doc(postId)
            .collection('postComments')
            .get();
        final actualCount = commentsSnapshot.docs.length;
        await postRef.update({
          'comments_count': actualCount >= 0 ? actualCount : 0,
        });
      } else {
        // Decrement safely - ensure it doesn't go below 0
        final newCount = (currentCount - 1).clamp(0, double.infinity).toInt();
        await postRef.update({
          'comments_count': newCount,
        });
      }

      return true;
    } catch (e) {
      print('Error deleting comment: $e');
      return false;
    }
  }

  // Delete all comments for a post
  Future<void> deletePostComments(String postId) async {
    try {
      final commentsSnapshot = await _firestore
          .collection('comments')
          .doc(postId)
          .collection('postComments')
          .get();

      for (var doc in commentsSnapshot.docs) {
        await doc.reference.delete();
      }
    } catch (e) {
      print('Error deleting post comments: $e');
    }
  }
}
