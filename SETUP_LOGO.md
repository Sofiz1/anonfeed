# Setup Logo Images

## What You Need to Do

Your app is now configured to use logo images in the splash screen and throughout the app.

### Step 1: Add Your Logo Files

Place your logo images in the `assets/images/` folder:

```
anonfeed/
└── assets/
    └── images/
        ├── logo.png    (recommended for splash screen)
        └── logo.jpeg   (alternative format)
```

### Step 2: Create Logo Files

You have two options:

**Option A: Use Your Own Logo**
- Replace logo.png with your actual logo (recommended: 1024x1024px or larger)
- PNG format is best (supports transparency)

**Option B: Generate a Simple Logo**
- Logo must be at least 192x192 pixels
- Recommended size: 1024x1024 pixels
- Formats supported: PNG, JPEG

### Step 3: Configure Splash Screen

After adding the logo, run:

```bash
flutter clean
flutter pub get
flutter run
```

## Splash Screen Configuration

The splash screen will use the logo from `assets/images/logo.png`

It appears:
1. **iOS**: Launch screen
2. **Android**: Splash screen 
3. **Web**: Loading screen
4. **Windows/macOS**: Loading screen

## Where Logo Appears in App

1. **Login Screen** - Center logo
2. **Splash Screen** - While app loads
3. **Empty States** - When no content to show
4. **Profile** - User avatar default

## File Structure After Setup

```
anonfeed/
├── assets/
│   └── images/
│       ├── logo.png      ← Your logo here
│       └── logo.jpeg     ← Or here
├── lib/
├── android/
├── ios/
├── web/
└── windows/
```

## Logo Requirements

### Minimum
- Size: 192x192 pixels
- Format: PNG or JPEG
- Transparency: Recommended (PNG)

### Recommended
- Size: 1024x1024 pixels or larger
- Format: PNG with transparent background
- Colors: Match your brand
- Style: Simple, clean, scalable

## Next Steps

1. Create or download your logo
2. Save as `assets/images/logo.png`
3. Run `flutter clean && flutter pub get`
4. Run `flutter run`
5. ✅ Logo appears on splash screen!

## Important Notes

- **Assets path must match exactly**: `assets/images/logo.png`
- **PNG is preferred** (supports transparency)
- **Must rebuild app** after adding assets
- **Clear cache** if logo doesn't appear: `flutter clean`

## Using the Logo in Code

The logo is automatically used in:

```dart
// Login screen
Image.asset('assets/images/logo.png')

// Splash screen (configured below)
// App automatically displays logo while loading
```

## Troubleshooting

**Logo doesn't appear?**
1. Verify file exists: `assets/images/logo.png`
2. Run: `flutter clean && flutter pub get`
3. Rebuild app: `flutter run`

**Wrong logo showing?**
1. Check file path matches exactly
2. Ensure file is valid image
3. Try refreshing: `flutter run --no-fast-start`

**File not found error?**
1. Create `assets/images/` folder manually
2. Add logo files there
3. Ensure pubspec.yaml has assets section (already done)

## Next: Deploy with Logo

After adding your logo, your app is ready to:
- Download on PC/Phone
- Deploy to app stores
- Publish to web

See `DEPLOY_WITH_AUTH.md` for deployment steps.
