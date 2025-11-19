# Deploy App with New Authentication

## Pre-Deployment Checklist

### Testing ✅
- [ ] Email/Password sign up works
- [ ] Email/Password sign in works
- [ ] Google Sign-In works on Android
- [ ] Posts can be created after login
- [ ] Comments work
- [ ] Likes work
- [ ] Search works
- [ ] Profile loads correctly

### Code Quality ✅
- [ ] No compile errors: `flutter analyze`
- [ ] Tests pass: `flutter test`
- [ ] No console warnings on app startup

### Firebase ✅
- [ ] Email/Password enabled in Authentication
- [ ] Firestore in test mode (for development)
- [ ] Firebase Storage rules allow uploads
- [ ] Users collection exists in Firestore
- [ ] Service accounts/keys are secure

---

## iOS Deployment (App Store)

### Prerequisites
- Apple Developer account
- Xcode 14+
- iOS 11.0+ deployment target
- Provisioning profiles

### Steps

1. **Fix Google Sign-In (or use Email/Password only)**
   ```bash
   # Follow iOS_TROUBLESHOOTING.md or FIX_iOS_GOOGLE_SIGNIN.md
   ```

2. **Update Version**
   ```bash
   # Edit ios/Runner/Info.plist or pubspec.yaml
   # Change CFBundleShortVersionString = 1.0.1
   ```

3. **Build Release**
   ```bash
   flutter clean
   flutter pub get
   flutter build ios --release
   ```

4. **Create Archive in Xcode**
   ```bash
   open ios/Runner.xcworkspace
   # Select: Product → Archive
   # Wait for build to complete
   ```

5. **Upload to App Store**
   ```bash
   # In Xcode Organizer:
   # Right-click Archive → Distribute App
   # Follow prompts to upload to App Store
   ```

### iOS App Store Submission
- App name: AnonFeed
- Description: "Share your thoughts anonymously"
- Category: Social Networking
- Content rating: None (no explicit content)
- Privacy policy: Required (add link)
- Screenshots: 5-10 app screenshots
- Keywords: anonymous, feed, social, chat

---

## Android Deployment (Google Play)

### Prerequisites
- Google Play Developer account ($25 one-time)
- Keystore file (for signing APK)

### Steps

1. **Create Keystore (if not exists)**
   ```bash
   keytool -genkey -v -keystore ~/upload-keystore.jks \
     -keyalg RSA -keysize 2048 -validity 10000 \
     -alias upload
   ```

2. **Update Signing Config**
   
   Edit `android/key.properties`:
   ```properties
   storePassword=YOUR_STORE_PASSWORD
   keyPassword=YOUR_KEY_PASSWORD
   keyAlias=upload
   storeFile=~/upload-keystore.jks
   ```

3. **Update Build Gradle**
   
   Edit `android/app/build.gradle`:
   ```gradle
   signingConfigs {
     release {
       keyAlias keystoreProperties['keyAlias']
       keyPassword keystoreProperties['keyPassword']
       storeFile file(keystoreProperties['storeFile'])
       storePassword keystoreProperties['storePassword']
     }
   }
   
   buildTypes {
     release {
       signingConfig signingConfigs.release
     }
   }
   ```

4. **Build AAB (Recommended)**
   ```bash
   flutter clean
   flutter pub get
   flutter build appbundle --release
   # Output: build/app/outputs/bundle/release/app-release.aab
   ```

5. **Upload to Google Play**
   - Go to Google Play Console
   - Create new app
   - Upload AAB file
   - Fill in app details
   - Set pricing (free)
   - Submit for review

### Google Play Store Listing
- App name: AnonFeed
- Short description: "Share your thoughts anonymously"
- Full description: ~500 words about features
- Screenshots: 4+ landscape screenshots
- Feature graphic: 1024x500px
- Category: Social
- Content rating: Unrated (no explicit content)
- Privacy policy: Link required
- Contact: Your email

---

## Web Deployment (Firebase Hosting)

### Prerequisites
- Firebase project active
- Firebase CLI installed

### Steps

1. **Build Web**
   ```bash
   flutter clean
   flutter pub get
   flutter build web --release --web-renderer canvaskit
   ```

2. **Deploy to Firebase**
   ```bash
   firebase deploy --only hosting
   ```

3. **Access at**
   ```
   https://anonfeed-2a2a1.firebaseapp.com/
   ```

---

## Android Emulator Deployment (Testing)

```bash
flutter clean
flutter pub get
flutter run -d emulator-5554 --release
```

---

## iOS Simulator Deployment (Testing)

```bash
flutter clean
flutter pub get
flutter run -d "iPhone 15" --release
```

---

## Security Considerations Before Production

### Firestore Rules
Replace test mode rules with production rules in `firestore.rules`:

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users can read/write their own data
    match /users/{uid} {
      allow read, write: if request.auth.uid == uid;
    }
    
    // Anyone can read posts
    match /posts/{postId} {
      allow read: if request.auth != null;
      allow create: if request.auth != null;
      allow update, delete: if request.auth.uid == resource.data.user_id;
    }
    
    // Anyone authenticated can comment
    match /comments/{postId}/postComments/{commentId} {
      allow read: if request.auth != null;
      allow create: if request.auth != null;
      allow delete: if request.auth.uid == resource.data.user_id;
    }
    
    // Like rules
    match /likes/{postId}/userLikes/{userId} {
      allow read, write: if request.auth.uid == userId;
    }
  }
}
```

### Firebase Storage Rules
```
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    // Profile images
    match /profiles/{uid}/{allPaths=**} {
      allow read;
      allow write: if request.auth.uid == uid;
    }
    
    // Post images
    match /posts/{postId}/{allPaths=**} {
      allow read;
      allow write: if request.auth != null;
    }
  }
}
```

### Email/Password Security
- ✅ Minimum 6 characters enforced
- ✅ Firebase handles password hashing
- ✅ Consider adding: password reset email
- ✅ Consider adding: email verification

### API Keys
- [ ] Don't commit API keys to git
- [ ] Use Firebase CLI authentication
- [ ] Set up service account for backend (if needed)

---

## Post-Deployment Monitoring

1. **Monitor Firebase Console**
   - Go to: https://console.firebase.google.com/
   - Check authentication metrics
   - Monitor database usage
   - Check for errors

2. **Test Features**
   - Create test accounts
   - Post content
   - Test commenting
   - Test likes
   - Test search

3. **User Feedback**
   - Collect app reviews
   - Monitor app store ratings
   - Fix reported bugs quickly

---

## Rollback Plan

If issues occur:

1. **Pause Production**
   - Remove from app stores (if critical)

2. **Fix Issue**
   - Update code
   - Test thoroughly

3. **Redeploy**
   - Bump version number
   - Test on all platforms
   - Resubmit to stores

---

## Version History

```
Version 1.0.0 - Initial Release
├── Email/Password auth
├── Google Sign-In (Android/Web)
├── Posts, comments, likes
├── Search functionality
└── User profiles

Future Versions
├── Email verification
├── Password reset
├── Better iOS Google Sign-In
├── Profile customization
└── Direct messaging
```

---

## Support & Maintenance

- Monitor app store reviews
- Fix bugs promptly
- Update Firebase SDKs monthly
- Security patches: immediate
- Feature updates: quarterly

