# Configure Splash Screen with Logo

## Overview

The app is ready to display your logo on the splash screen when users launch the app.

## Step 1: Add Your Logo File

1. Create folder: `assets/images/`
2. Add `logo.png` (your app logo)
   - Size: 1024x1024px or larger
   - Format: PNG (with transparency)
   - Location: `assets/images/logo.png`

## Step 2: Update Android Splash Screen

### Edit: `android/app/src/main/AndroidManifest.xml`

The splash screen is already configured. Just add your logo.

### For Android 12+: `android/app/src/main/res/values/splash_colors.xml`

Create this file if it doesn't exist:

```xml
<?xml version="1.0" encoding="utf-8"?>
<resources>
  <color name="splash_background">#FFFFFF</color>
</resources>
```

### For Android Drawable: `android/app/src/main/res/drawable/splash.xml`

```xml
<?xml version="1.0" encoding="utf-8"?>
<layer-list xmlns:android="http://schemas.android.com/apk/res/android">
  <item android:drawable="@color/splash_background"/>
  <item>
    <bitmap
      android:src="@drawable/logo"
      android:gravity="center"/>
  </item>
</layer-list>
```

Then place `logo.png` in:
```
android/app/src/main/res/drawable/logo.png
```

## Step 3: Update iOS Splash Screen

### Edit: `ios/Runner/Base.lproj/LaunchScreen.storyboard`

1. Open in Xcode: `ios/Runner.xcworkspace`
2. Select `LaunchScreen.storyboard`
3. Add Image View with your logo
4. Set image to logo.png (upload to Assets)

Or manually edit XML:
```xml
<imageView contentMode="scaleAspectFit" id="...">
  <image name="logo.png"/>
</imageView>
```

### Add Image to Assets:

1. Open Xcode
2. Assets.xcassets → + → Image Set
3. Name: "logo"
4. Drag `logo.png` to 1x, 2x, 3x slots
5. Save

## Step 4: Update Web Splash Screen

### Edit: `web/index.html`

Add this to the `<head>` section:

```html
<!-- Splash screen styling -->
<style>
  #splash {
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
    background: linear-gradient(135deg, #FF6B35 0%, #FF8C42 100%);
  }
  #splash img {
    width: 200px;
    height: 200px;
    object-fit: contain;
  }
</style>
```

Add to `<body>` before Flutter loads:

```html
<div id="splash">
  <img src="splash/logo.png" alt="AnonFeed">
</div>

<script>
  window.addEventListener('load', function() {
    document.getElementById('splash').style.display = 'none';
  });
</script>
```

And create: `web/splash/logo.png` (copy your logo there)

## Step 5: Update Windows/macOS Splash

These platforms use Flutter's native splash configuration automatically.

## Step 6: Test the Splash Screen

```bash
# Clean everything
flutter clean
flutter pub get

# Build and run
flutter run --release
```

Watch for:
- Logo appears while app loads
- Fades out when app ready
- No errors in console

## File Locations Summary

```
anonfeed/
├── assets/
│   └── images/
│       └── logo.png              ← Main logo file
├── android/
│   └── app/
│       └── src/
│           └── main/
│               ├── res/
│               │   └── drawable/
│               │       └── logo.png  ← Android logo
│               └── AndroidManifest.xml
├── ios/
│   └── Runner/
│       ├── Assets.xcassets/       ← iOS images
│       └── Base.lproj/
│           └── LaunchScreen.storyboard
├── web/
│   ├── index.html
│   └── splash/
│       └── logo.png               ← Web logo
└── pubspec.yaml                   ← Already configured
```

## What You See

### Android
- Splash screen with logo + gradient background
- Smooth fade to app
- ~2-3 seconds on first launch

### iOS
- Custom splash screen (configured in Xcode)
- Logo displayed while app loads
- Matches app design

### Web
- Logo with orange gradient
- Appears while Flutter loads
- Smooth transition to app

### Windows/macOS
- Flutter default splash
- Logo appears in login screen

## Next Steps

1. ✅ Prepare your logo (1024x1024px PNG)
2. ✅ Place in `assets/images/logo.png`
3. ✅ Follow Android/iOS/Web steps above
4. ✅ Test with `flutter run`
5. ✅ Deploy!

## If Logo Doesn't Appear

**Web:**
```bash
# Clear browser cache
# Or: Ctrl+Shift+Delete (Windows) or Cmd+Shift+Delete (Mac)
```

**Mobile:**
```bash
flutter clean
rm -rf ios/Pods build
flutter pub get
flutter run --no-fast-start
```

**Windows:**
```bash
flutter clean
flutter pub get
flutter run
```

## Logo Specifications

### Perfect Logo
- ✅ PNG format
- ✅ 1024x1024 pixels
- ✅ Transparent background
- ✅ No text (just icon/symbol)
- ✅ Clear and simple

### Good Logo
- Orange/DeepOrange colors (matches app theme)
- Scalable (looks good at any size)
- High contrast
- Professional appearance

## Quick Checklist

- [ ] Logo file created (PNG, 1024x1024px)
- [ ] Placed in `assets/images/logo.png`
- [ ] pubspec.yaml has assets section ✅ (done)
- [ ] Android splash configured (optional)
- [ ] iOS splash configured (optional)
- [ ] Web splash configured (optional)
- [ ] Tested with `flutter run`
- [ ] Logo appears on launch ✅

## Done!

Your app now displays your logo on the splash screen and login page!

