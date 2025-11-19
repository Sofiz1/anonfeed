import 'package:flutter/material.dart';
import 'dart:ui';
import '../services/auth_service.dart';
import '../services/database_service.dart';

class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  final AuthService _authService = AuthService();
  final DatabaseService _databaseService = DatabaseService();
  final TextEditingController _contentController = TextEditingController();
  bool _isPosting = false;

  Future<void> _createPost() async {
    if (_contentController.text.trim().isEmpty) {
      _showSnackBar('Please enter some content', Colors.red);
      return;
    }
    final user = _authService.currentUser;
    if (user == null) return;
    setState(() => _isPosting = true);
    try {
      final userData = await _authService.getUserData(user.uid);
      if (userData == null) throw Exception('User data not found');
      final hashtags = _extractHashtags(_contentController.text);
      final success = await _databaseService.createPost(
        userId: user.uid,
        username: userData.username,
        contentText: _contentController.text.trim(),
        imageUrl: '',
        hashtags: hashtags,
      );
      if (mounted) {
        if (success) {
          _contentController.clear();
          setState(() => _isPosting = false);
          _showSnackBar('Post created successfully!', Colors.green);
          Future.delayed(const Duration(milliseconds: 300), () {
            if (mounted && Navigator.canPop(context)) {
              Navigator.of(context).pop(true);
            }
          });
        } else {
          throw Exception('Failed to create post');
        }
      }
    } catch (e) {
      debugPrint('Error creating post: $e');
      if (mounted) {
        setState(() => _isPosting = false);
        _showSnackBar('Failed to create post. Please try again.', Colors.red);
      }
    }
  }

  void _showSnackBar(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  List<String> _extractHashtags(String text) {
    final regex = RegExp(r'#(\w+)');
    final matches = regex.allMatches(text);
    return matches.map((match) => match.group(1)!).toList();
  }

  @override
  void dispose() {
    _contentController.dispose();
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
          child: const Text(
            'Create Post',
            style: TextStyle(fontWeight: FontWeight.w900, fontSize: 24, letterSpacing: 0.5),
          ),
        ),
        backgroundColor: Colors.grey[850],
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Center(
              child: _isPosting
                  ? const SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.deepOrange),
                      ),
                    )
                  : TextButton.icon(
                      onPressed: _createPost,
                      icon: const Icon(Icons.send, size: 20),
                      label: const Text('Post'),
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.deepOrange,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                      ),
                    ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Main input card
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: LinearGradient(
                    colors: [Colors.grey[800]!, Colors.grey[850]!],
                  ),
                  border: Border.all(color: Colors.white.withOpacity(0.05)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      TextField(
                        controller: _contentController,
                        maxLines: 12,
                        maxLength: 10000,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                          height: 1.6,
                        ),
                        decoration: InputDecoration(
                          hintText: "What's on your mind?",
                          hintStyle: TextStyle(fontSize: 16, color: Colors.grey[500]),
                          border: InputBorder.none,
                          counterStyle: TextStyle(color: Colors.grey[600]),
                        ),
                        autofocus: true,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // Tips section
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: LinearGradient(
                    colors: [
                      Colors.deepOrange.withOpacity(0.15),
                      Colors.deepOrange.withOpacity(0.05),
                    ],
                  ),
                  border: Border.all(color: Colors.deepOrange.withOpacity(0.3), width: 1.5),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.deepOrange.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              Icons.lightbulb_outline,
                              color: Colors.deepOrange.shade400,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Text(
                            'Tips for Better Posts',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      _buildTipItem('Use #hashtags to categorize your post'),
                      const SizedBox(height: 8),
                      _buildTipItem('Be respectful and kind to others'),
                      const SizedBox(height: 8),
                      _buildTipItem('Keep it anonymous and safe'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // Character count indicator
              Align(
                alignment: Alignment.centerRight,
                child: ValueListenableBuilder(
                  valueListenable: _contentController,
                  builder: (context, value, child) {
                    final count = value.text.length;
                    return Text(
                      '$count/10000',
                      style: TextStyle(
                        fontSize: 12,
                        color: count > 9000
                            ? Colors.red
                            : count > 8000
                                ? Colors.orange
                                : Colors.grey[500],
                        fontWeight: FontWeight.w600,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTipItem(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: Colors.deepOrange.shade400,
              shape: BoxShape.circle,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: TextStyle(fontSize: 14, color: Colors.grey[300], height: 1.5),
          ),
        ),
      ],
    );
  }
}
