@echo off
echo ========================================
echo   Deploying AnonFeed to Firebase Hosting
echo ========================================
echo.

echo Step 1: Building Flutter web app...
flutter build web --release
if %errorlevel% neq 0 (
    echo ERROR: Flutter build failed!
    pause
    exit /b 1
)

echo.
echo Step 2: Deploying Firestore rules...
firebase deploy --only firestore:rules
if %errorlevel% neq 0 (
    echo WARNING: Firestore rules deployment failed. Continuing anyway...
)

echo.
echo Step 3: Deploying to Firebase Hosting...
firebase deploy --only hosting
if %errorlevel% neq 0 (
    echo ERROR: Deployment failed!
    pause
    exit /b 1
)

echo.
echo ========================================
echo   Deployment Complete!
echo ========================================
echo.
echo Your app should be live at:
echo https://anonfeed-2a2a1.web.app
echo https://anonfeed-2a2a1.firebaseapp.com
echo.
pause

