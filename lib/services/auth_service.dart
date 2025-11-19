import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';

class AuthService {
  FirebaseAuth? _auth;
  late final GoogleSignIn _googleSignIn;
  FirebaseFirestore? _firestore;
  
  AuthService() {
    try {
      if (Firebase.apps.isNotEmpty) {
        _auth = FirebaseAuth.instance;
        _firestore = FirebaseFirestore.instance;
        
        // Configure Google Sign-In for web
        // Scopes: Only request email and profile, avoid People API
        _googleSignIn = GoogleSignIn(
          scopes: ['email', 'profile'],
          // clientId will be read from web/index.html meta tag
        );
      } else {
        _googleSignIn = GoogleSignIn();
        _auth = null;
        _firestore = null;
      }
    } catch (e) {
      // Firebase not initialized
      _googleSignIn = GoogleSignIn();
      _auth = null;
      _firestore = null;
    }
  }

  // Get current user
  User? get currentUser => _auth?.currentUser;

  // Stream of auth state changes
  Stream<User?> get authStateChanges {
    if (_auth == null) {
      return Stream.value(null);
    }
    return _auth!.authStateChanges();
  }

  // Sign in with Google
  Future<UserModel?> signInWithGoogle() async {
    if (_auth == null || _firestore == null) {
      throw Exception('Firebase is not initialized. Please configure Firebase first.');
    }
    
    try {
      // Trigger Google Sign In
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) return null;

      // Obtain auth details
      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      // Create credentials
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // Sign in to Firebase
      final UserCredential userCredential = await _auth!.signInWithCredential(
        credential,
      );

      // Check if user exists in Firestore
      final userDoc = await _firestore!
          .collection('users')
          .doc(userCredential.user!.uid)
          .get();

      UserModel userModel;

      if (!userDoc.exists) {
        // Create new user in Firestore
        final username = googleUser.email.split('@')[0];
        userModel = UserModel(
          uid: userCredential.user!.uid,
          email: googleUser.email,
          username: username,
          profileImage: googleUser.photoUrl ?? '',
          createdAt: DateTime.now(),
        );

        await _firestore!
            .collection('users')
            .doc(userCredential.user!.uid)
            .set(userModel.toMap());
      } else {
        userModel = UserModel.fromSnapshot(userDoc);
      }

      return userModel;
    } catch (e, stackTrace) {
      print('Error signing in with Google: $e');
      print('Stack trace: $stackTrace');
      // Re-throw to show the actual error
      rethrow;
    }
  }

  // Get user data from Firestore
  Future<UserModel?> getUserData(String uid) async {
    if (_firestore == null) return null;
    try {
      final doc = await _firestore!.collection('users').doc(uid).get();
      if (doc.exists) {
        return UserModel.fromSnapshot(doc);
      }
      return null;
    } catch (e) {
      print('Error getting user data: $e');
      return null;
    }
  }

  // Update user profile
  Future<bool> updateUserProfile({
    required String uid,
    String? username,
    String? profileImage,
  }) async {
    if (_firestore == null) return false;
    try {
      final Map<String, dynamic> updates = {};
      if (username != null) updates['username'] = username;
      if (profileImage != null) updates['profile_image'] = profileImage;

      await _firestore!.collection('users').doc(uid).update(updates);
      return true;
    } catch (e) {
      print('Error updating user profile: $e');
      return false;
    }
  }

  // Sign in with Email/Password
  Future<UserModel?> signInWithEmail(String email, String password) async {
    if (_auth == null || _firestore == null) {
      throw Exception('Firebase is not initialized. Please configure Firebase first.');
    }

    try {
      final userCredential = await _auth!.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Get user data from Firestore
      final userDoc = await _firestore!
          .collection('users')
          .doc(userCredential.user!.uid)
          .get();

      if (userDoc.exists) {
        return UserModel.fromSnapshot(userDoc);
      }
      return null;
    } catch (e, stackTrace) {
      print('Error signing in with email: $e');
      print('Stack trace: $stackTrace');
      rethrow;
    }
  }

  // Sign up with Email/Password
  Future<UserModel?> signUpWithEmail({
    required String email,
    required String password,
    required String username,
  }) async {
    if (_auth == null || _firestore == null) {
      throw Exception('Firebase is not initialized. Please configure Firebase first.');
    }

    try {
      final userCredential = await _auth!.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Create user in Firestore
      final userModel = UserModel(
        uid: userCredential.user!.uid,
        email: email,
        username: username,
        profileImage: '',
        createdAt: DateTime.now(),
      );

      await _firestore!
          .collection('users')
          .doc(userCredential.user!.uid)
          .set(userModel.toMap());

      return userModel;
    } catch (e, stackTrace) {
      print('Error signing up with email: $e');
      print('Stack trace: $stackTrace');
      rethrow;
    }
  }

  // Sign out
  Future<void> signOut() async {
    await _googleSignIn.signOut();
    if (_auth != null) {
      await _auth!.signOut();
    }
  }
}
