# Fix Google Sign-In Client ID

## Quick Fix (2 minutes):

1. **Open Firebase Console**: https://console.firebase.google.com/project/anonfeed-2a2a1/authentication/providers

2. **Click on "Google"** in the Sign-in providers list

3. **Look for "Web SDK configuration"** section

4. **Copy the "Web client ID"** (it looks like: `511184951228-xxxxxxxxxxxx.apps.googleusercontent.com`)

5. **Open `web/index.html`** in your project

6. **Find this line** (around line 26):
   ```html
   <meta name="google-signin-client_id" content="511184951228-xxxxx.apps.googleusercontent.com">
   ```

7. **Replace** `511184951228-xxxxx.apps.googleusercontent.com` with your actual Client ID

8. **Save the file**

9. **Restart the app**: Press `r` in the terminal (or restart: `flutter run -d chrome`)

## That's it! Google Sign-In should work now.

If you can't find it, the Client ID is also in:
- Google Cloud Console → APIs & Services → Credentials → OAuth 2.0 Client IDs

