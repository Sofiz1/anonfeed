# Deploy Commands - Copy & Paste Ready

## Before Any Deployment: Prepare Logo

```bash
# 1. Create assets folder
mkdir -p assets/images

# 2. Copy your logo here as: assets/images/logo.png
# (Make it 1024x1024px PNG format)

# 3. Clean everything
flutter clean
flutter pub get
```

## Deploy to Web (Recommended - Fastest)

### Build Web Release
```bash
flutter build web --release
```

**Output Location:**
```
build/web/
```

**Deploy to Firebase Hosting (Free):**
```bash
# Install Firebase CLI (if not already installed)
npm install -g firebase-tools

# Login to Firebase
firebase login

# Deploy
firebase deploy --only hosting
```

**Your app will be live at:**
```
https://anonfeed-2a2a1.firebaseapp.com/
```

**Or share the `build/web/` folder anywhere:**
- Netlify (drop folder, instant deploy)
- Vercel (drop folder, instant deploy)
- GitHub Pages (push code, auto-deploy)
- Any web server (FTP/SFTP upload)

---

## Deploy to Windows Desktop

### Build Windows Executable
```bash
flutter build windows --release
```

**Output Location:**
```
build/windows/runner/Release/AnonFeed.exe
```

**For Users:**
```
1. Download AnonFeed.exe
2. Run the .exe file
3. App installs and opens
4. Ready to use!
```

**To Share:**
- Email the .exe file
- Upload to cloud (Google Drive, OneDrive, Dropbox)
- Create GitHub Release and attach .exe
- Zip with: `Compress-Archive -Path "build/windows/runner/Release" -DestinationPath AnonFeed.zip`

---

## Deploy to Android

### For Direct Download (Quickest)
```bash
flutter build apk --release
```

**Output Location:**
```
build/app/outputs/apk/release/app-release.apk
```

**For Users:**
```
1. Download app-release.apk on Android phone
2. Open Files → tap APK
3. "Install from unknown source" → Allow
4. App installs
5. Find in app drawer and open
6. Ready to use!
```

**To Share:**
- Email the APK
- Upload to Google Drive and share link
- Use file sharing service (WeTransfer, etc)
- Create GitHub Release with APK attached

### For Google Play Store (Professional)
```bash
flutter build appbundle --release
```

**Output Location:**
```
build/app/outputs/bundle/release/app-release.aab
```

**Steps:**
```
1. Go to Google Play Console
2. Create new app (if not exists)
3. Upload AAB file
4. Fill in app details
5. Submit for review
6. Wait 24-48 hours for approval
7. App appears in Play Store
```

---

## Deploy to iPhone/iOS

### Prerequisites
```
- macOS computer (required for iOS builds)
- Xcode installed
- Apple Developer account ($99/year)
```

### Build iOS Release
```bash
flutter build ios --release
```

**Next Steps (in Xcode):**
```bash
# Open iOS workspace
open ios/Runner.xcworkspace

# In Xcode:
# 1. Select Generic iOS Device (top selector)
# 2. Product → Archive
# 3. Wait for build to complete
# 4. Organizer window opens automatically
# 5. Select latest archive
# 6. Click "Distribute App"
# 7. Choose "App Store Connect" 
# 8. Follow upload steps
# 9. Wait 1-2 days for App Store review
# 10. App appears in App Store
```

---

## Quick Command Reference

### Prepare (Do This First)
```bash
cd ~/Desktop/anonfeed
flutter clean
flutter pub get
```

### Test Locally
```bash
flutter run -d chrome      # Test on web
flutter run -d windows     # Test on Windows
flutter run -d emulator    # Test on Android emulator
```

### Build for Download/Install

**Web (Play in browser):**
```bash
flutter build web --release
# Share: build/web/ folder
```

**Windows (Download & install):**
```bash
flutter build windows --release
# Share: build/windows/runner/Release/AnonFeed.exe
```

**Android Phone (Download & install):**
```bash
flutter build apk --release
# Share: build/app/outputs/apk/release/app-release.apk
```

**Android Play Store:**
```bash
flutter build appbundle --release
# Upload: build/app/outputs/bundle/release/app-release.aab
```

**iPhone App Store (macOS only):**
```bash
flutter build ios --release
# Then: Open Xcode → Archive → Distribute to App Store
```

---

## File Sizes (Approximate)

| Build | Size | Time |
|-------|------|------|
| Web | 150-200 MB | 2-3 min |
| Windows EXE | 200+ MB | 2-3 min |
| Android APK | 80-100 MB | 3-5 min |
| Android AAB | 50-80 MB | 3-5 min |
| iOS | 150+ MB | 5-10 min |

---

## Deployment Checklist

### Before Building
- [ ] Logo added to `assets/images/logo.png`
- [ ] `flutter clean && flutter pub get` completed
- [ ] Tested with `flutter run -d chrome`
- [ ] Logo appears on login screen
- [ ] All features working

### For Web/Windows/Android
- [ ] Build command completed
- [ ] Output file verified (check size)
- [ ] File not corrupted (try downloading if you built it)

### For App Stores
- [ ] Google Play Console account ready
- [ ] Apple Developer account ready ($99)
- [ ] Privacy policy URL ready
- [ ] App screenshots prepared
- [ ] App description written

---

## Troubleshooting Build Issues

### "flutter: command not found"
```bash
# Add Flutter to PATH (Windows)
# Or reinstall Flutter from flutter.dev
```

### "Build failed"
```bash
flutter clean
flutter pub get
# Try build again
```

### "Out of disk space"
```bash
# Each build takes ~500MB
# Clean old builds:
flutter clean

# Then retry build
```

### "Permission denied" (Mac/Linux)
```bash
sudo flutter build [command]
# Or fix Flutter installation
```

---

## Download Links for Your Users

### After Building Web
```
Email/Share this link:
https://anonfeed-2a2a1.firebaseapp.com/

Open in any browser:
- Chrome
- Firefox
- Safari
- Edge
```

### After Building Windows
```
Email/Share this file:
AnonFeed.exe (from build/windows/runner/Release/)

Users double-click to install and run
```

### After Building Android APK
```
Email/Share this file:
app-release.apk (from build/app/outputs/apk/release/)

Users download, tap, choose "Install from unknown sources"
```

### After Publishing to Google Play
```
Share this link:
https://play.google.com/store/apps/details?id=com.yourcompany.anonfeed

Users download directly from Play Store
```

### After Publishing to App Store
```
Share this link:
https://apps.apple.com/app/anonfeed/id[YOUR_APP_ID]

Users download directly from App Store
```

---

## Full Deployment Examples

### Example 1: Share Web App (Quickest)
```bash
# 1. Build
flutter build web --release

# 2. Deploy to Firebase (FREE!)
firebase deploy --only hosting

# 3. Share link
# "Check out my app: https://anonfeed-2a2a1.firebaseapp.com/"
```

### Example 2: Share Windows App
```bash
# 1. Build
flutter build windows --release

# 2. Zip the output
Compress-Archive -Path "build/windows/runner/Release" -DestinationPath AnonFeed.zip

# 3. Share AnonFeed.zip
# "Download, extract, run AnonFeed.exe"
```

### Example 3: Share Android App (Direct)
```bash
# 1. Build
flutter build apk --release

# 2. Upload APK somewhere
# (Email, Google Drive, GitHub, etc)

# 3. Share download link
# "Download app-release.apk and tap to install on Android"
```

### Example 4: Publish to App Store (Professional)
```bash
# Android:
flutter build appbundle --release
# Upload to Google Play Console, wait 1-3 days

# iOS (macOS only):
flutter build ios --release
# Archive in Xcode, submit to App Store, wait 1-2 days

# Result:
# "Find AnonFeed in your app store!"
```

---

## Monitor Your Deployment

### Firebase Hosting
```bash
# Check deployment status
firebase hosting:sites

# View logs
firebase functions:log
```

### Google Play Console
```
https://play.google.com/console → Your app → Analytics
```

### App Store Connect
```
https://appstoreconnect.apple.com → Your app → Analytics
```

---

## Success!

Once deployed:
- ✅ Share links/files with friends
- ✅ Post on social media
- ✅ Get user feedback
- ✅ Fix bugs and redeploy
- ✅ Add new features

Your AnonFeed app is live! 🚀

