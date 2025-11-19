# iOS Troubleshooting Guide

## Problem: "Google Sign-In Setup Required - Failed" on iPhone

### Why This Happens

Google Sign-In on iOS requires specific configuration:
1. GoogleService-Info.plist file
2. URL Schemes in Xcode
3. Info.plist entries

If any of these are missing or wrong, you get this error.

### Solution: Use Email/Password Instead (Quickest Fix)

**Status**: ✅ Email/Password works perfectly on iOS!

1. Open app on iPhone
2. Tap "Don't have an account? Sign Up"
3. Create account with email and password
4. Done! Full access to app

**This is the recommended approach** until you fix Google Sign-In.

---

## How to Fix iOS Google Sign-In (Complete Steps)

### Step 1: Get Updated GoogleService-Info.plist

1. Visit: https://console.firebase.google.com/
2. Select **anonfeed** project
3. Click ⚙️ **Project Settings**
4. Go to **Your apps** section
5. Find **iOS** app and click **Google Services**
6. Download `GoogleService-Info.plist`

### Step 2: Add File to Xcode

1. Open Terminal:
   ```bash
   open ios/Runner.xcworkspace
   ```

2. In Xcode:
   - Right-click on **Runner** folder (left sidebar)
   - Select **Add Files to "Runner"**
   - Select downloaded `GoogleService-Info.plist`
   - ✅ Check: **Copy items if needed**
   - ✅ Check: **Add to targets: Runner**
   - Click **Add**

3. Verify file appears in Xcode project

### Step 3: Configure URL Schemes

1. In Xcode, click **Runner** (top of sidebar)
2. Click **Runner** again (not the app)
3. Go to **Signing & Capabilities** tab
4. Click **+ Capability** button
5. Search and add **URL Types**

6. Click **+ button** to add new URL type:
   - **Identifier**: (leave empty or use: com.google)
   - **URL Schemes**: 
     - Look in `GoogleService-Info.plist` for `REVERSED_CLIENT_ID`
     - It looks like: `com.googleusercontent.apps.1234567890-abcdefg`
     - Paste that value here

### Step 4: Update Info.plist

1. In Xcode, find and open `ios/Runner/Info.plist`
2. Right-click in editor and select **Add Row**
3. Add this key (copy the REVERSED_CLIENT_ID from GoogleService-Info.plist):

```
Key: CFBundleURLTypes
Type: Array
├─ Item 0: Dictionary
   ├─ CFBundleURLSchemes: Array
   │  └─ Item 0: String = com.googleusercontent.apps.YOUR_REVERSED_CLIENT_ID
```

Or in XML format:
```xml
<key>CFBundleURLTypes</key>
<array>
  <dict>
    <key>CFBundleURLSchemes</key>
    <array>
      <string>com.googleusercontent.apps.YOUR_REVERSED_CLIENT_ID</string>
    </array>
  </dict>
</array>
```

### Step 5: Clean and Rebuild

```bash
cd ios
rm -rf Pods
cd ..
flutter clean
rm pubspec.lock
flutter pub get
cd ios
pod install
cd ..
flutter run -d ios
```

### Step 6: Test

1. App launches
2. Tap "Continue with Google"
3. Google Sign-In should work now!

---

## Verify Installation Checklist

- [ ] GoogleService-Info.plist in Xcode project
- [ ] GoogleService-Info.plist shows in **Runner** targets
- [ ] **Signing & Capabilities** has **URL Types**
- [ ] URL Schemes contains REVERSED_CLIENT_ID
- [ ] Info.plist has CFBundleURLTypes
- [ ] Ran `flutter clean`
- [ ] Ran `pod install`
- [ ] Rebuilt with `flutter run`

---

## Still Not Working?

### Try These Steps

1. **Check Deployment Target**
   ```
   Xcode → Runner → General → Minimum Deployment → iOS 11.0+
   ```

2. **Verify GoogleService-Info.plist**
   ```
   Right-click file → Show in Finder
   Open in text editor → Check content is valid
   ```

3. **Check Pod Installation**
   ```bash
   cd ios
   pod deintegrate
   pod install
   cd ..
   ```

4. **Delete Build Artifacts**
   ```bash
   flutter clean
   rm -rf ios/Pods
   rm ios/Podfile.lock
   cd ios && pod install && cd ..
   flutter run -d ios
   ```

5. **Try Different iOS Simulator**
   - Some simulators cache old config
   - Try: iPhone 15, iPhone 14, iPhone SE

6. **Try Real iPhone Device**
   - Sometimes simulator behaves differently
   - Real device is more reliable for testing

### Error Messages & Solutions

| Error | Fix |
|-------|-----|
| "URL scheme not found" | Check URL Schemes in Signing & Capabilities |
| "GoogleService-Info.plist missing" | Drag file into Xcode, check Copy items is checked |
| "REVERSED_CLIENT_ID invalid" | Copy exact value from GoogleService-Info.plist |
| "Cannot build" | Run `flutter clean && flutter pub get` |
| "Pod install fails" | Delete ios/Pods and run `pod install` again |

---

## Recommended: Use Email/Password for Now

While fixing Google Sign-In (which takes time), **use Email/Password authentication**:

✅ Works on iPhone immediately
✅ Works on all platforms
✅ No extra configuration needed
✅ Same user data stored in Firestore
✅ Can add Google Sign-In later

**Toggle**: On sign in screen, click "Don't have account? Sign Up"

---

## Still Having Issues?

1. Compare your setup with official guide:
   - https://firebase.google.com/docs/auth/flutter/federated-auth

2. Check Flutter Google Sign-In docs:
   - https://pub.dev/packages/google_sign_in

3. Verify Firebase Console settings:
   - Project → Authentication → Providers → Google (should be enabled ✅)

---

## Quick Summary

**Short term**: Use Email/Password ✅
**Long term**: Follow Steps 1-5 above
**Support**: Email/Password fully works while you debug

