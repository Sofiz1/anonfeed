# How to Get Google Sign-In Client ID

## Quick Steps:

1. **Go to Firebase Console**: https://console.firebase.google.com/
2. **Select your project**: `anonfeed-2a2a1`
3. **Go to**: Authentication → Sign-in method
4. **Click on**: Google
5. **Look for**: "Web SDK configuration"
6. **Copy the**: "Web client ID" (it looks like: `511184951228-xxxxx.apps.googleusercontent.com`)

## Alternative Method:

1. **Go to Google Cloud Console**: https://console.cloud.google.com/
2. **Select your project**: `anonfeed-2a2a1`
3. **Go to**: APIs & Services → Credentials
4. **Find**: "OAuth 2.0 Client IDs"
5. **Look for**: "Web client" (or create one if it doesn't exist)
6. **Copy the**: Client ID

## After Getting the Client ID:

1. Open `web/index.html`
2. Find the line: `<meta name="google-signin-client_id" content="...">`
3. Replace `511184951228-xxxxx.apps.googleusercontent.com` with your actual Client ID
4. Save the file
5. Restart the app: `flutter run -d chrome`

