# Logo Setup - Quick Instructions

## TL;DR (2 Minutes)

1. **Create your logo** (or use one you have)
   - Format: PNG
   - Size: 1024x1024 pixels or larger
   - Style: Clean, simple design

2. **Save it here:**
   ```
   assets/images/logo.png
   ```

3. **Run these commands:**
   ```bash
   flutter clean
   flutter pub get
   flutter run
   ```

4. ✅ **Done!** Logo appears on login screen

## What Changed in Code

- `pubspec.yaml` - Added assets section
- `lib/screens/login_screen.dart` - Uses logo.png instead of icon

## Important Files

| File | Purpose |
|------|---------|
| `assets/images/logo.png` | Your logo (you need to add this!) |
| `pubspec.yaml` | ✅ Already configured for images |
| `login_screen.dart` | ✅ Already updated to use logo |

## Where Logo Appears

✅ Login screen - Center of login form  
✅ Splash screen - When app loads (after setup)  

## Create Logo Fast

### Option 1: Use Existing Logo
- Move your logo to `assets/images/logo.png`
- Done!

### Option 2: Design Simple Logo
Use any design tool:
- Figma (free online)
- Canva (free templates)
- GIMP (free desktop)
- Any graphics software

Requirements:
- PNG format
- 1024x1024 px minimum
- Transparent background (optional but nice)

### Option 3: Placeholder
Use temporary logo while building:
```
# Create simple 200x200 orange square as placeholder
# You can replace it later with real logo
```

## Directory Structure

**Before:**
```
anonfeed/
├── lib/
├── android/
├── ios/
└── ... (no assets folder)
```

**After (what you need to create):**
```
anonfeed/
├── assets/
│   └── images/
│       └── logo.png    ← You add this!
├── lib/
├── android/
├── ios/
└── ...
```

## Verify Everything is Ready

**pubspec.yaml check:**
```yaml
flutter:
  assets:
    - assets/images/logo.png    # ✅ Already added
    - assets/images/logo.jpeg
```

**Login screen check:**
```dart
Image.asset(
  'assets/images/logo.png',     # ✅ Already updated
  ...
)
```

## Deploy Steps

Once logo is in place:

```bash
# 1. Clean
flutter clean

# 2. Get dependencies
flutter pub get

# 3. Run (test on web first)
flutter run -d chrome
```

## What You'll See

### Login Screen
```
┌─────────────────────┐
│   [YOUR LOGO HERE]  │  ← Logo from assets/images/logo.png
│   ANONFEED          │
│   Share anonymously │
│                     │
│  [Email input]      │
│  [Password input]   │
│  [Sign In button]   │
└─────────────────────┘
```

## Troubleshooting

### "Logo not showing"
```bash
# 1. Check file exists
#    assets/images/logo.png

# 2. Clean and rebuild
flutter clean
flutter pub get
flutter run

# 3. Check pubspec.yaml has:
#    assets:
#      - assets/images/logo.png
```

### "File not found error"
```bash
# Make sure folder structure is correct
mkdir -p assets/images
# Then put logo.png in assets/images/
```

### "Logo looks bad"
- Increase size: Use 1024x1024 or larger
- Check format: Must be PNG or JPEG
- Check file: Make sure it's not corrupted

## Next: Deploy to App Stores

After logo is set up, see: `DEPLOY_WITH_AUTH.md`

For splash screen customization, see: `CONFIGURE_SPLASH_SCREEN.md`

## Summary

- ✅ Code already prepared
- ✅ pubspec.yaml already configured
- ✅ Just add your logo.png file
- ✅ Run `flutter clean && flutter pub get && flutter run`
- ✅ Done!

**Status: Ready to add your logo!**

