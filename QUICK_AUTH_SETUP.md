# Quick Authentication Setup

## Current Status

✅ **Email/Password** - Ready to use immediately  
✅ **Google Sign-In** - Works on Android/Windows/Web  
⚠️ **Google Sign-In (iOS)** - Needs configuration fix  

## Quick Start

### 1. Test Email/Password (Works Everywhere)

**On iPhone:**
1. Launch app
2. Tap "Don't have an account? Sign Up"
3. Create account with:
   - Username: `myusername`
   - Email: `myemail@gmail.com`
   - Password: `password123`
4. ✅ You're logged in!

**Use this method** until iOS Google Sign-In is fixed.

### 2. Firebase Console Check

Go to: https://console.firebase.google.com/u/0/project/anonfeed-2a2a1/authentication/users

You should see your newly created user listed!

### 3. Fix iOS Google Sign-In (Optional)

See: **FIX_iOS_GOOGLE_SIGNIN.md**

## Login Screen Navigation

```
┌─────────────────────────────────┐
│         AnonFeed App            │
├─────────────────────────────────┤
│  Sign In | Sign Up              │ ← Switch tabs
│  [Email input]                  │
│  [Password input]               │
│  [Username input] (Sign Up)     │
│  [Sign In/Up Button]            │
│                                 │
│  Don't have account? Sign Up    │ ← Toggle link
│                                 │
│  ─────────── OR ────────────   │
│  [Continue with Google]         │
│  [Terms text]                   │
└─────────────────────────────────┘
```

## Multiple Auth Methods Work Together

- Users can sign up with Email/Password
- Same users can sign in with Google (if configured)
- One person = One user document in Firestore
- Seamless switching between methods

## Troubleshooting

| Issue | Solution |
|-------|----------|
| iOS Google Sign-In fails | Use Email/Password or see FIX_iOS_GOOGLE_SIGNIN.md |
| Email already in use | You already signed up, use Sign In instead |
| Password too weak | Use at least 6 characters |
| Can't log in | Check email/password are correct |
| Network error | Check internet connection |

## Files Changed

```
lib/
├── services/
│   └── auth_service.dart        ← Added email/password methods
└── screens/
    └── login_screen.dart         ← New UI with both auth methods
```

## Important Notes

1. **Email/Password is fully functional** - Use this immediately on iOS
2. **No additional Firebase setup needed** - Already enabled
3. **Google Sign-In will work** once iOS is fixed
4. **All data is secure** - Uses Firebase authentication

