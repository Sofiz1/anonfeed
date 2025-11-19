# Firebase Setup Guide for AnonFeed

This guide will help you set up Firebase for the AnonFeed application.

## Prerequisites
- Flutter SDK installed
- Firebase CLI installed (`npm install -g firebase-tools`)
- A Google account

## Step 1: Create a Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click "Add project"
3. Enter project name: `anonfeed` (or your preferred name)
4. Disable Google Analytics (optional for MVP)
5. Click "Create project"

## Step 2: Enable Authentication

1. In Firebase Console, go to **Authentication**
2. Click "Get started"
3. Click on "Google" under Sign-in providers
4. Enable Google Sign-in
5. Add your support email
6. Click "Save"

## Step 3: Create Firestore Database

1. In Firebase Console, go to **Firestore Database**
2. Click "Create database"
3. Choose "Start in test mode" (for development)
4. Select a location closest to you
5. Click "Enable"

### Security Rules (Update after testing)

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users collection
    match /users/{userId} {
      allow read: if true;
      allow write: if request.auth != null && request.auth.uid == userId;
    }
    
    // Posts collection
    match /posts/{postId} {
      allow read: if true;
      allow create: if request.auth != null;
      allow update, delete: if request.auth != null && 
                             resource.data.user_id == request.auth.uid;
    }
    
    // Comments collection
    match /comments/{postId}/postComments/{commentId} {
      allow read: if true;
      allow create: if request.auth != null;
      allow delete: if request.auth != null && 
                    resource.data.user_id == request.auth.uid;
    }
    
    // Likes collection
    match /likes/{postId}/userLikes/{userId} {
      allow read: if true;
      allow write: if request.auth != null && request.auth.uid == userId;
    }
  }
}
```

## Step 4: Enable Storage

1. In Firebase Console, go to **Storage**
2. Click "Get started"
3. Choose "Start in test mode"
4. Click "Done"

### Storage Rules (Update after testing)

```
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /posts/{imageId} {
      allow read: if true;
      allow write: if request.auth != null;
    }
    match /profiles/{imageId} {
      allow read: if true;
      allow write: if request.auth != null;
    }
  }
}
```

## Step 5: Set Up FlutterFire CLI

1. Install FlutterFire CLI:
```bash
dart pub global activate flutterfire_cli
```

2. Login to Firebase:
```bash
firebase login
```

3. Configure your Flutter app:
```bash
flutterfire configure
```

This will:
- Create `firebase_options.dart` file
- Configure Android and iOS apps
- Set up Firebase configuration

4. Select your Firebase project
5. Select the platforms (Android, iOS, Web)

## Step 6: Android Setup

### Add SHA-1 Key for Google Sign-In

1. Get your debug SHA-1:
```bash
cd android
./gradlew signingReport
```

2. Copy the SHA-1 key

3. In Firebase Console, go to **Project Settings**
4. Scroll to "Your apps"
5. Click on your Android app
6. Add the SHA-1 fingerprint
7. Download the updated `google-services.json`
8. Replace `android/app/google-services.json` with the new file

### Update android/app/build.gradle.kts

Ensure you have this at the bottom:
```kotlin
apply(plugin = "com.google.gms.google-services")
```

### Update android/build.gradle.kts

Add to dependencies:
```kotlin
classpath("com.google.gms:google-services:4.4.0")
```

## Step 7: iOS Setup (if needed)

1. In Firebase Console, download `GoogleService-Info.plist`
2. Add it to `ios/Runner/` in Xcode
3. Update `ios/Podfile` minimum version to 13.0

## Step 8: Install Dependencies

Run in your project root:
```bash
flutter pub get
```

## Step 9: Test the App

1. Run the app:
```bash
flutter run
```

2. Sign in with Google
3. Test creating posts
4. Test liking and commenting

## Firestore Database Structure

```
users/
  {uid}/
    - uid: string
    - email: string
    - username: string
    - profile_image: string
    - created_at: timestamp

posts/
  {postId}/
    - post_id: string
    - user_id: string
    - username: string
    - content_text: string
    - image_url: string
    - hashtags: array
    - created_at: timestamp
    - likes_count: number
    - comments_count: number

comments/
  {postId}/
    postComments/
      {commentId}/
        - comment_id: string
        - post_id: string
        - user_id: string
        - username: string
        - comment_text: string
        - created_at: timestamp

likes/
  {postId}/
    userLikes/
      {userId}/
        - liked_at: timestamp
```

## Troubleshooting

### Google Sign-In Issues
- Make sure SHA-1 is added in Firebase Console
- Download and replace google-services.json
- Clean and rebuild: `flutter clean && flutter pub get`

### Firestore Permission Denied
- Check Security Rules in Firestore
- Make sure user is authenticated
- Verify rules allow the operation

### Storage Upload Issues
- Check Storage Rules
- Verify user is authenticated
- Check file size limits

## Production Deployment

Before deploying to production:

1. **Update Firestore Security Rules** - Use strict rules
2. **Update Storage Security Rules** - Add file size and type restrictions
3. **Enable App Check** - Protect against abuse
4. **Set up Firebase Analytics** - Track usage
5. **Configure proper indexing** - For better query performance
6. **Add backup strategy** - Regular Firestore backups

## Resources

- [FlutterFire Documentation](https://firebase.flutter.dev/)
- [Firebase Console](https://console.firebase.google.com/)
- [Firebase Security Rules](https://firebase.google.com/docs/rules)
