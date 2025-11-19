import 'package:flutter/material.dart';
import 'dart:ui';
import '../models/post_model.dart';
import '../models/comment_model.dart';
import '../services/auth_service.dart';
import '../services/database_service.dart';
import 'package:timeago/timeago.dart' as timeago;

class CommentsScreen extends StatefulWidget {
  final PostModel post;
  const CommentsScreen({super.key, required this.post});

  @override
  State<CommentsScreen> createState() => _CommentsScreenState();
}

class _CommentsScreenState extends State<CommentsScreen> {
  final DatabaseService _databaseService = DatabaseService();
  final AuthService _authService = AuthService();
  final TextEditingController _commentController = TextEditingController();
  bool _isSubmitting = false;

  Future<void> _addComment() async {
    if (_commentController.text.trim().isEmpty) return;
    final user = _authService.currentUser;
    if (user == null) return;
    setState(() => _isSubmitting = true);
    final userData = await _authService.getUserData(user.uid);
    if (userData == null) {
      setState(() => _isSubmitting = false);
      return;
    }
    try {
      final success = await _databaseService.addComment(
        postId: widget.post.postId,
        userId: user.uid,
        username: userData.username,
        commentText: _commentController.text.trim(),
      );
      if (mounted) {
        setState(() => _isSubmitting = false);
        if (success) {
          _commentController.clear();
          FocusScope.of(context).unfocus();
        }
      }
    } catch (e) {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        title: ShaderMask(
          shaderCallback: (bounds) => LinearGradient(
            colors: [Colors.deepOrange.shade400, Colors.deepOrange.shade700],
          ).createShader(bounds),
          child: const Text('Comments', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 24)),
        ),
        backgroundColor: Colors.grey[850],
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Post preview
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey[850],
              border: Border(bottom: BorderSide(color: Colors.white.withOpacity(0.05))),
            ),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(colors: [Colors.deepOrange.shade400, Colors.deepOrange.shade700]),
                  ),
                  child: const Center(
                    child: Text('A', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'AnonFeed',
                        style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14, color: Colors.white),
                      ),
                      Text(
                        timeago.format(widget.post.createdAt),
                        style: TextStyle(color: Colors.grey[500], fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              widget.post.contentText,
              style: const TextStyle(fontSize: 14, color: Colors.white, height: 1.5),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          // Comments list
          Expanded(
            child: StreamBuilder<List<CommentModel>>(
              stream: _databaseService.getComments(widget.post.postId),
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.error_outline, size: 60, color: Colors.deepOrange),
                        const SizedBox(height: 16),
                        const Text('Error loading comments', style: TextStyle(color: Colors.white)),
                      ],
                    ),
                  );
                }
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                final comments = snapshot.data ?? [];
                if (comments.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.comment_outlined, size: 60, color: Colors.grey[600]),
                        const SizedBox(height: 16),
                        Text('No comments yet', style: TextStyle(fontSize: 16, color: Colors.grey[400])),
                        const SizedBox(height: 8),
                        Text('Be the first!', style: TextStyle(fontSize: 14, color: Colors.grey[600])),
                      ],
                    ),
                  );
                }
                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  itemCount: comments.length,
                  itemBuilder: (context, index) {
                    final comment = comments[index];
                    final isOwner = _authService.currentUser?.uid == comment.userId;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          gradient: LinearGradient(colors: [Colors.grey[800]!, Colors.grey[850]!]),
                          border: Border.all(color: Colors.white.withOpacity(0.05)),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: LinearGradient(
                                    colors: [Colors.deepOrange.shade400, Colors.deepOrange.shade700],
                                  ),
                                ),
                                child: const Center(
                                  child: Text('A', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'AnonFeed',
                                          style: const TextStyle(fontWeight: FontWeight.w700, color: Colors.white, fontSize: 13),
                                        ),
                                        Text(
                                          timeago.format(comment.createdAt),
                                          style: TextStyle(color: Colors.grey[600], fontSize: 11),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      comment.commentText,
                                      style: TextStyle(color: Colors.grey[300], fontSize: 13, height: 1.4),
                                    ),
                                  ],
                                ),
                              ),
                              if (isOwner)
                                IconButton(
                                  icon: const Icon(Icons.delete, size: 16),
                                  color: Colors.red,
                                  onPressed: () => _databaseService.deleteComment(widget.post.postId, comment.commentId),
                                  tooltip: 'Delete',
                                ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          // Input field
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey[850],
              border: Border(top: BorderSide(color: Colors.white.withOpacity(0.05))),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[800],
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: Colors.white.withOpacity(0.1)),
                    ),
                    child: TextField(
                      controller: _commentController,
                      style: const TextStyle(color: Colors.white, fontSize: 14),
                      decoration: InputDecoration(
                        hintText: 'Add a comment...',
                        hintStyle: TextStyle(color: Colors.grey[600]),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      ),
                      maxLines: null,
                      enabled: !_isSubmitting,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: _isSubmitting ? null : _addComment,
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.deepOrange.shade400, Colors.deepOrange.shade700],
                      ),
                      shape: BoxShape.circle,
                    ),
                    child: _isSubmitting
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2, valueColor: AlwaysStoppedAnimation<Color>(Colors.white)),
                          )
                        : const Icon(Icons.send, color: Colors.white, size: 18),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
