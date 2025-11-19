# Quick Firebase Setup Guide

## Prerequisites
✅ Firebase CLI is installed (you have it!)
✅ FlutterFire CLI is installed (you have it!)

## Step-by-Step Setup

### Step 1: Create Firebase Project (Do this in browser)

1. Go to https://console.firebase.google.com/
2. Click **"Add project"** or **"Create a project"**
3. Enter project name: `anonfeed` (or any name you prefer)
4. Click **Continue**
5. **Disable Google Analytics** (optional, you can enable later)
6. Click **Create project**
7. Wait for project to be created, then click **Continue**

### Step 2: Enable Authentication

1. In Firebase Console, click **Authentication** in the left menu
2. Click **Get started**
3. Click on **Google** under "Sign-in providers"
4. Toggle **Enable**
5. Enter a **Support email** (your email)
6. Click **Save**

### Step 3: Create Firestore Database

1. In Firebase Console, click **Firestore Database** in the left menu
2. Click **Create database**
3. Select **Start in test mode** (for development)
4. Choose a **location** closest to you
5. Click **Enable**

### Step 4: Enable Storage (OPTIONAL - Skip if you don't want to pay)

**Note:** Firebase Storage may require a billing account. The app works fine without it - you just won't be able to upload images.

If you want to enable Storage:
1. In Firebase Console, click **Storage** in the left menu
2. Click **Get started**
3. Select **Start in test mode**
4. Click **Done**

**You can skip this step and continue!** The app will work without Storage.

### Step 5: Configure Flutter App

Run this command in your terminal:

```bash
flutterfire configure
```

**When prompted:**
- Select your Firebase project (the one you just created)
- Select platforms: **Chrome (web)**, **Windows**, and any others you want
- It will create `lib/firebase_options.dart` automatically

### Step 6: Test the App

```bash
flutter run -d chrome
```

The app should now work with Firebase! You can sign in with Google.

## Troubleshooting

**If `flutterfire configure` doesn't work:**
1. Make sure you're logged in: `firebase login`
2. Make sure you have a Firebase project created
3. Try: `dart pub global activate flutterfire_cli` (if needed)

**If Google Sign-In doesn't work:**
- Make sure Google Sign-In is enabled in Firebase Console
- Check that you selected the correct Firebase project in `flutterfire configure`

## Need Help?

See `FIREBASE_SETUP.md` for more detailed instructions.

