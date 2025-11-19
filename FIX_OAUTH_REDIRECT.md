# Fix OAuth Redirect URI Mismatch Error

## Quick Fix (5 minutes):

The error `redirect_uri_mismatch` means your production URL is not authorized for Google Sign-In. Follow these steps:

### Step 1: Go to Google Cloud Console

1. Open: https://console.cloud.google.com/
2. Select your project: **anonfeed-2a2a1**
   - If you don't see it, click the project dropdown at the top and select it

### Step 2: Navigate to OAuth Credentials

1. Click the **☰ (hamburger menu)** in the top left
2. Go to: **APIs & Services** → **Credentials**
3. Find: **OAuth 2.0 Client IDs** section
4. Look for a client ID that matches: `511184951228-09etbobfs4ct93ro775gd20fblm8gpto.apps.googleusercontent.com`
   - It should be named something like "Web client (auto created by Google Service)" or "Web client"

### Step 3: Add Authorized Redirect URIs

1. **Click on the OAuth client ID** (the one with your Client ID)
2. Scroll down to **"Authorized redirect URIs"** section
3. Click **"+ ADD URI"** for each of these URLs:

   **Add these exact URLs:**
   ```
   https://anonfeed-2a2a1.web.app
   https://anonfeed-2a2a1.firebaseapp.com
   https://anonfeed-2a2a1.web.app/__/auth/handler
   https://anonfeed-2a2a1.firebaseapp.com/__/auth/handler
   ```

4. **Click "SAVE"** at the bottom

### Step 4: Wait a Few Minutes

- Google takes 1-5 minutes to propagate the changes
- Try signing in again after waiting

### Step 5: Test

1. Go to: https://anonfeed-2a2a1.web.app
2. Try signing in with Google
3. It should work now!

---

## Alternative: Add via Firebase Console

1. Go to: https://console.firebase.google.com/project/anonfeed-2a2a1/authentication/providers
2. Click on **Google** in the Sign-in providers
3. Scroll down and look for **Authorized domains** or **Authorized redirect URIs**
4. Add: `anonfeed-2a2a1.web.app` and `anonfeed-2a2a1.firebaseapp.com`

---

## Important Notes:

- **Don't remove existing URIs** - just add the new ones
- **Wait 1-5 minutes** after saving before testing
- **Both .web.app and .firebaseapp.com URLs** should be added
- The `/__/auth/handler` paths are needed for Firebase Auth

---

## If You Still Get Errors:

1. Make sure you saved the changes in Google Cloud Console
2. Wait a few more minutes for changes to propagate
3. Clear your browser cache or try incognito/private mode
4. Check that the Client ID in `web/index.html` matches the one in Google Cloud Console

