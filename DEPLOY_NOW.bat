@echo off
echo ========================================
echo   Deploying AnonFeed to Firebase Hosting
echo ========================================
echo.
echo This will:
echo 1. Build the Flutter web app
echo 2. Deploy Firestore security rules
echo 3. Deploy the app to Firebase Hosting
echo.
pause

echo.
echo Step 1/3: Building Flutter web app (this may take a few minutes)...
flutter build web --release
if %errorlevel% neq 0 (
    echo.
    echo ERROR: Flutter build failed!
    echo Please fix any errors and try again.
    pause
    exit /b 1
)

echo.
echo Step 2/3: Deploying Firestore security rules...
firebase deploy --only firestore:rules
if %errorlevel% neq 0 (
    echo.
    echo WARNING: Firestore rules deployment failed.
    echo You may need to deploy rules manually from Firebase Console.
    echo Continuing with hosting deployment...
)

echo.
echo Step 3/3: Deploying to Firebase Hosting...
firebase deploy --only hosting
if %errorlevel% neq 0 (
    echo.
    echo ERROR: Hosting deployment failed!
    echo Make sure you're logged in: firebase login
    pause
    exit /b 1
)

echo.
echo ========================================
echo   DEPLOYMENT COMPLETE!
echo ========================================
echo.
echo Your app is now live at:
echo https://anonfeed-2a2a1.web.app
echo https://anonfeed-2a2a1.firebaseapp.com
echo.
echo Share this URL with anyone you want!
echo.
pause

