# Quick Deploy Guide

## Option 1: Use the Automated Script (Easiest)

Just double-click **`DEPLOY_NOW.bat`** and follow the prompts!

## Option 2: Manual Commands

Open PowerShell or Command Prompt in this folder and run:

```bash
# 1. Build the app
flutter build web --release

# 2. Deploy Firestore rules
firebase deploy --only firestore:rules

# 3. Deploy to hosting
firebase deploy --only hosting
```

## First Time Setup

If you haven't logged into Firebase yet:

```bash
firebase login
```

This will open your browser to authenticate.

## What Happens After Deploy

Your app will be available at:
- **https://anonfeed-2a2a1.web.app**
- **https://anonfeed-2a2a1.firebaseapp.com**

## Updating Your App

Whenever you make changes, just run `DEPLOY_NOW.bat` again!

## Troubleshooting

**Build fails?**
- Make sure Flutter is installed: `flutter doctor`
- Make sure web support is enabled: `flutter config --enable-web`

**Deploy fails?**
- Make sure you're logged in: `firebase login`
- Check your project: `firebase projects:list`
- Enable Hosting in Firebase Console if you haven't already

**App doesn't work online?**
- Make sure Firestore rules are deployed
- Check Firebase Console → Hosting for deployment status
- Verify your Firebase project settings

---

**That's it! Double-click `DEPLOY_NOW.bat` to get started! 🚀**

