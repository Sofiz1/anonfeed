import 'package:flutter/material.dart';
import 'dart:ui';
import '../services/auth_service.dart';
import '../services/database_service.dart';
import '../models/post_model.dart';
import 'comments_screen.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:cached_network_image/cached_network_image.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final DatabaseService _databaseService = DatabaseService();
  final AuthService _authService = AuthService();
  final Map<String, bool> _likedPosts = {};

  @override
  void initState() {
    super.initState();
    _loadLikedPosts();
  }

  Future<void> _loadLikedPosts() async {
    final user = _authService.currentUser;
    if (user == null) return;
    final posts = await _databaseService.getPosts().first;
    for (var post in posts) {
      final isLiked = await _databaseService.hasUserLikedPost(post.postId, user.uid);
      if (mounted) setState(() => _likedPosts[post.postId] = isLiked);
    }
  }

  Future<void> _toggleLike(PostModel post) async {
    try {
      final user = _authService.currentUser;
      if (user == null) return;
      final wasLiked = _likedPosts[post.postId] ?? false;
      if (mounted) setState(() => _likedPosts[post.postId] = !wasLiked);
      final success = await _databaseService.likePost(post.postId, user.uid);
      if (!success) {
        if (mounted) {
          setState(() => _likedPosts[post.postId] = wasLiked);
          _showSnackBar('Failed to update like', Colors.red);
        }
      } else {
        try {
          final isNowLiked = await _databaseService.hasUserLikedPost(post.postId, user.uid);
          if (mounted) setState(() => _likedPosts[post.postId] = isNowLiked);
        } catch (e) {
          debugPrint('Error verifying like: $e');
        }
      }
    } catch (e) {
      debugPrint('Error toggling like: $e');
      _showSnackBar('An error occurred', Colors.red);
    }
  }

  void _showSnackBar(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(16),
      ),
    );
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
          child: const Text(
            'AnonFeed',
            style: TextStyle(fontWeight: FontWeight.w900, fontSize: 28, letterSpacing: 1),
          ),
        ),
        backgroundColor: Colors.grey[850],
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: StreamBuilder<List<PostModel>>(
        stream: _databaseService.getPosts(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return _buildErrorState();
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final posts = snapshot.data ?? [];
          if (posts.isEmpty) return _buildEmptyState();
          return RefreshIndicator(
            onRefresh: () async => await _loadLikedPosts(),
            color: Colors.deepOrange,
            backgroundColor: Colors.grey[850],
            child: ListView.builder(
              itemCount: posts.length,
              padding: const EdgeInsets.all(12),
              itemBuilder: (context, index) {
                return _buildPremiumPostCard(posts[index], index);
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.deepOrange.withOpacity(0.2),
            ),
            child: Icon(Icons.error_outline, size: 60, color: Colors.deepOrange),
          ),
          const SizedBox(height: 16),
          const Text(
            'Error loading posts',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.white),
          ),
          const SizedBox(height: 8),
          Text(
            'Pull down to refresh',
            style: TextStyle(fontSize: 14, color: Colors.grey[400]),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.deepOrange.withOpacity(0.2),
            ),
            child: Icon(Icons.post_add, size: 60, color: Colors.deepOrange),
          ),
          const SizedBox(height: 16),
          const Text(
            'No posts yet',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Colors.white),
          ),
          const SizedBox(height: 8),
          Text(
            'Be the first to create a post!',
            style: TextStyle(fontSize: 14, color: Colors.grey[400]),
          ),
        ],
      ),
    );
  }

  Widget _buildPremiumPostCard(PostModel post, int index) {
    final isLiked = _likedPosts[post.postId] ?? false;
    final isOwner = _authService.currentUser?.uid == post.userId;

    return Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            colors: [Colors.grey[800]!, Colors.grey[850]!],
          ),
          border: Border.all(color: Colors.white.withOpacity(0.05), width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header with avatar and delete button
                Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [Colors.deepOrange.shade400, Colors.deepOrange.shade700],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.deepOrange.withOpacity(0.4),
                            blurRadius: 8,
                          ),
                        ],
                      ),
                      child: const Center(
                        child: Text('A', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'AnonFeed',
                            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15, color: Colors.white),
                          ),
                          Text(
                            timeago.format(post.createdAt),
                            style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                          ),
                        ],
                      ),
                    ),
                    if (isOwner)
                      PopupMenuButton(
                        color: Colors.grey[900],
                        itemBuilder: (context) => [
                          PopupMenuItem(
                            child: const Row(
                              children: [Icon(Icons.delete, size: 18, color: Colors.red), SizedBox(width: 8), Text('Delete', style: TextStyle(color: Colors.red))],
                            ),
                            onTap: () => _handleDeletePost(post),
                          ),
                        ],
                      ),
                  ],
                ),
                const SizedBox(height: 12),
                // Content
                Text(
                  post.contentText,
                  style: const TextStyle(fontSize: 15, color: Colors.white, height: 1.5),
                ),
                const SizedBox(height: 12),
                // Image
                if (post.imageUrl.isNotEmpty)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: CachedNetworkImage(
                      imageUrl: post.imageUrl,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: 240,
                      placeholder: (context, url) => Container(
                        height: 240,
                        color: Colors.grey[700],
                        child: const Center(child: CircularProgressIndicator()),
                      ),
                      errorWidget: (context, url, error) => Container(
                        height: 240,
                        color: Colors.grey[700],
                        child: const Icon(Icons.error, color: Colors.red),
                      ),
                    ),
                  ),
                if (post.imageUrl.isNotEmpty) const SizedBox(height: 12),
                // Hashtags
                if (post.hashtags.isNotEmpty)
                  Wrap(
                    spacing: 8,
                    children: post.hashtags.map((tag) {
                      return Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(colors: [Colors.deepOrange.withOpacity(0.3), Colors.deepOrange.withOpacity(0.1)]),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.deepOrange.withOpacity(0.5)),
                        ),
                        child: Text('#$tag', style: const TextStyle(fontSize: 12, color: Colors.deepOrange, fontWeight: FontWeight.w500)),
                      );
                    }).toList(),
                  ),
                if (post.hashtags.isNotEmpty) const SizedBox(height: 12),
                // Actions
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => _toggleLike(post),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          decoration: BoxDecoration(
                            color: isLiked ? Colors.red.withOpacity(0.2) : Colors.white.withOpacity(0.05),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: isLiked ? Colors.red.withOpacity(0.5) : Colors.transparent),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(isLiked ? Icons.favorite : Icons.favorite_border, color: isLiked ? Colors.red : Colors.white70, size: 18),
                              const SizedBox(width: 6),
                              Text('${post.likesCount}', style: TextStyle(color: isLiked ? Colors.red : Colors.white70, fontSize: 13)),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => CommentsScreen(post: post))),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.05),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.transparent),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.comment_outlined, color: Colors.white70, size: 18),
                              const SizedBox(width: 6),
                              Text('${post.commentsCount >= 0 ? post.commentsCount : 0}', style: const TextStyle(color: Colors.white70, fontSize: 13)),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
        ),
    );
  }

  void _handleDeletePost(PostModel post) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.grey[900],
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Delete Post?', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
        content: Text(
          'This action cannot be undone.',
          style: TextStyle(color: Colors.grey[400]),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              try {
                await _databaseService.deletePost(post.postId);
              } catch (e) {
                _showSnackBar('Failed to delete post', Colors.red);
              }
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }
}
