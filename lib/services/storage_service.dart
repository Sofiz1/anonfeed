import 'dart:io';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:uuid/uuid.dart';

class StorageService {
  FirebaseStorage? _storage;
  final Uuid _uuid = const Uuid();
  
  StorageService() {
    try {
      if (Firebase.apps.isNotEmpty) {
        _storage = FirebaseStorage.instance;
      }
    } catch (e) {
      // Firebase Storage not available
      _storage = null;
    }
  }

  // Upload image to Firebase Storage
  Future<String?> uploadImage(File imageFile, String folderPath) async {
    if (_storage == null) {
      print('Firebase Storage is not configured. Image upload is not available.');
      return null;
    }
    
    try {
      final fileName = '${_uuid.v4()}.jpg';
      final ref = _storage!.ref().child('$folderPath/$fileName');

      final uploadTask = await ref.putFile(imageFile);
      final downloadUrl = await uploadTask.ref.getDownloadURL();

      return downloadUrl;
    } catch (e) {
      print('Error uploading image: $e');
      return null;
    }
  }

  // Upload post image
  Future<String?> uploadPostImage(File imageFile) async {
    return await uploadImage(imageFile, 'posts');
  }

  // Upload profile image
  Future<String?> uploadProfileImage(File imageFile) async {
    return await uploadImage(imageFile, 'profiles');
  }

  // Delete image from storage
  Future<bool> deleteImage(String imageUrl) async {
    if (_storage == null) {
      return false;
    }
    
    try {
      final ref = _storage!.refFromURL(imageUrl);
      await ref.delete();
      return true;
    } catch (e) {
      print('Error deleting image: $e');
      return false;
    }
  }
  
  // Check if storage is available
  bool get isAvailable => _storage != null;
}
