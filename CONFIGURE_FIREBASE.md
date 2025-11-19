# Configure Firebase for AnonFeed

## Step 1: Login to Firebase

Run this command in your terminal:

```bash
firebase login
```

**When prompted:**
- **Enable Gemini?** → Type `n` and press Enter (optional, you can skip it)
- A browser window will open
- Sign in with your Google account (the same one you used to create the Firebase project)
- Click "Allow" to authorize Firebase CLI
- Return to the terminal - it should say "Success! Logged in as [your-email]"

## Step 2: Configure Flutter App

After logging in, run:

```bash
dart pub global run flutterfire_cli:flutterfire configure
```

**When prompted:**
1. **Select a Firebase project** → Choose the project you created (e.g., "anonfeed")
2. **Select platforms** → Use arrow keys and spacebar to select:
   - ✅ **Chrome (web)**
   - ✅ **Windows**
   - (You can select others if you want, but these are the main ones)
3. Press Enter to confirm

This will:
- Create `lib/firebase_options.dart` file
- Configure Firebase for your Flutter app

## Step 3: Test the App

Run the app:

```bash
flutter run -d chrome
```

Now you should be able to:
- ✅ Sign in with Google
- ✅ Create posts
- ✅ Like and comment
- ✅ Search posts
- ⚠️ Image uploads won't work (Storage not enabled, but that's okay!)

## Troubleshooting

**If `firebase login` doesn't work:**
- Make sure you're using the same Google account that created the Firebase project
- Try: `firebase logout` then `firebase login` again

**If `flutterfire configure` doesn't find your project:**
- Make sure you're logged in: `firebase projects:list` should show your project
- Wait a few seconds after creating the project before running configure

**If you get errors:**
- Make sure you enabled Authentication and Firestore in Firebase Console
- Check that you selected the correct Firebase project

