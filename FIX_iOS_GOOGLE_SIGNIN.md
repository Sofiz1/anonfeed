# Fix Google Sign-In on iOS

If you're getting "Google Sign-In Setup Required - Failed" error on iOS, follow these steps:

## Step 1: Verify GoogleService-Info.plist

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Select your AnonFeed project
3. Go to **Project Settings** → **Your apps**
4. Find your iOS app and download the updated `GoogleService-Info.plist`
5. In Xcode:
   - Delete the old `GoogleService-Info.plist` (remove reference)
   - Drag the new file into Xcode under the `ios/Runner` folder
   - Check **Copy items if needed** and **Add to targets: Runner**

## Step 2: Check URL Schemes in Xcode

1. Open `ios/Runner.xcworkspace` in Xcode (NOT Runner.xcodeproj)
2. Go to **Runner** → **Signing & Capabilities**
3. Click **+ Capability** and add **URL Types** if missing
4. In **URL Types**, create a new entry with:
   - **Identifier**: com.googleusercontent.apps.YOUR_CLIENT_ID (found in GoogleService-Info.plist)
   - **URL Schemes**: Your reverse client ID (example: `com.googleusercontent.apps.123456789-abcdefghijk.apps.googleusercontent.com`)

## Step 3: Update Info.plist

1. In Xcode, go to `ios/Runner/Info.plist`
2. Add these keys (or verify they exist):

```xml
<key>GIDClientID</key>
<string>YOUR_CLIENT_ID.apps.googleusercontent.com</string>

<key>CFBundleURLTypes</key>
<array>
  <dict>
    <key>CFBundleURLSchemes</key>
    <array>
      <string>com.googleusercontent.apps.YOUR_CLIENT_ID</string>
    </array>
  </dict>
</array>
```

Replace `YOUR_CLIENT_ID` with the actual value from GoogleService-Info.plist

## Step 4: Clean and Rebuild

```bash
cd ios
rm -rf Pods
cd ..
flutter clean
flutter pub get
cd ios
pod install
cd ..
flutter run -d ios
```

## Step 5: Use Email/Password as Alternative

If Google Sign-In still fails on iOS, use the **Email/Password** authentication method instead. This is now fully supported in the app!

**To use Email/Password:**
1. Go to Firebase Console → Authentication → Sign-in method
2. Ensure **Email/Password** is **Enabled** (it already is)
3. On the login screen, tap "Sign Up" or "Sign In" to use email/password

## Step 6: Verify Firebase Configuration

1. In Firebase Console → **Project Settings** → **General**
2. Scroll down to see all platforms and their status
3. Make sure iOS app shows as configured
4. Download `GoogleService-Info.plist` again if needed

## Troubleshooting

**Still not working?**
- Try running on simulator vs. real device (sometimes simulator has network issues)
- Check iOS deployment target is 11.0 or higher
- Ensure you're using `ios/Runner.xcworkspace` not `.xcodeproj`
- Run `flutter doctor -v` and check iOS setup
- Try deleting app from device and reinstalling

**Quick Fix: Use Email/Password Instead**
- The app now fully supports Email/Password authentication
- This is the most reliable way to test if Firebase is working
- Google Sign-In can be configured later

