# Deploy AnonFeed to Firebase Hosting

This guide will help you deploy your Flutter web app to Firebase Hosting so it's available on the internet.

## Prerequisites

1. ✅ Firebase CLI installed
2. ✅ Logged into Firebase
3. ✅ Flutter web build working

## Step 1: Install Firebase CLI (if not already installed)

```bash
npm install -g firebase-tools
```

## Step 2: Login to Firebase

```bash
firebase login
```

This will open a browser window. Sign in with your Google account that has access to the Firebase project.

## Step 3: Verify Your Project

Make sure you're connected to the correct Firebase project:

```bash
firebase projects:list
```

If you need to change the project, edit `.firebaserc` and update the project ID.

## Step 4: Build Flutter Web App

Build your Flutter app for web production:

```bash
flutter build web --release
```

This will create optimized files in the `build/web` directory.

**Note:** This build process may take a few minutes.

## Step 5: Deploy Firestore Rules

First, deploy your Firestore security rules:

```bash
firebase deploy --only firestore:rules
```

This updates your Firestore security rules from `firestore.rules` file.

## Step 6: Deploy to Firebase Hosting

Deploy your web app:

```bash
firebase deploy --only hosting
```

This will:
- Upload your `build/web` files to Firebase Hosting
- Give you a URL like: `https://anonfeed-2a2a1.web.app` or `https://anonfeed-2a2a1.firebaseapp.com`

## Step 7: Access Your App

After deployment, you'll see a URL in the terminal output. Your app is now live on the internet!

Example URLs:
- `https://anonfeed-2a2a1.web.app`
- `https://anonfeed-2a2a1.firebaseapp.com`

## Quick Deploy (All at Once)

To deploy both rules and hosting at the same time:

```bash
flutter build web --release
firebase deploy
```

## Updating Your App

Whenever you make changes:

1. Build the web app: `flutter build web --release`
2. Deploy: `firebase deploy --only hosting`

Or use the quick deploy command above.

## Custom Domain (Optional)

If you want to use your own domain:

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Select your project
3. Go to **Hosting** in the left menu
4. Click **Add custom domain**
5. Follow the instructions to verify your domain

## Troubleshooting

### Build Fails
- Make sure you have Flutter web enabled: `flutter config --enable-web`
- Check for errors: `flutter doctor -v`

### Deploy Fails
- Make sure you're logged in: `firebase login`
- Check your project ID in `.firebaserc`
- Verify Firebase Hosting is enabled in Firebase Console

### App Not Loading
- Check Firebase Console → Hosting for deployment status
- Make sure Firestore rules are deployed
- Verify Firebase project settings

### Permission Errors
- Make sure Firestore rules are deployed: `firebase deploy --only firestore:rules`
- Check that your rules in `firestore.rules` match the ones in `FIRESTORE_RULES.txt`

## Important Notes

1. **Firestore Rules**: Make sure you've deployed your security rules to Firebase Console before deploying the app, or use `firebase deploy --only firestore:rules`

2. **First Deploy**: The first deployment may take a few minutes. Subsequent deployments are faster.

3. **Cache**: Browser may cache old versions. Hard refresh (Ctrl+F5 or Cmd+Shift+R) to see updates.

4. **Production Rules**: Before going live, make sure your Firestore rules are production-ready (not in test mode).

## Cost

Firebase Hosting has a free tier:
- **Free**: 10 GB storage, 360 MB/day transfer
- **Blaze Plan**: Pay as you go after free tier limits

For most apps, the free tier is sufficient.

---

**Your app is now live! 🎉**

Share your URL: `https://anonfeed-2a2a1.web.app`

