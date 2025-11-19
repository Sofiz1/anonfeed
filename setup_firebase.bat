@echo off
echo ========================================
echo Firebase Setup for AnonFeed
echo ========================================
echo.

echo Step 1: Login to Firebase
echo This will open your browser for authentication
firebase login --no-localhost
if %errorlevel% neq 0 (
    echo Firebase login failed. Please try again.
    pause
    exit /b 1
)

echo.
echo Step 2: Configure FlutterFire
echo This will guide you through Firebase configuration
flutterfire configure

echo.
echo ========================================
echo Setup Complete!
echo ========================================
echo.
echo Next steps:
echo 1. Make sure you've created a Firebase project at console.firebase.google.com
echo 2. Enable Authentication with Google Sign-In
echo 3. Create a Firestore Database
echo 4. Enable Firebase Storage
echo.
echo See FIREBASE_SETUP.md for detailed instructions.
pause

