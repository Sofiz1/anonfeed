@echo off
echo ========================================
echo Firebase Configuration for AnonFeed
echo ========================================
echo.

echo Step 1: Checking Firebase login status...
firebase projects:list >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo You need to login to Firebase first.
    echo This will open your browser for authentication.
    echo.
    pause
    firebase login
    if %errorlevel% neq 0 (
        echo.
        echo Login failed. Please try again.
        pause
        exit /b 1
    )
) else (
    echo You are already logged in!
)

echo.
echo Step 2: Configuring Flutter app with Firebase...
echo.
dart pub global run flutterfire_cli:flutterfire configure

if %errorlevel% equ 0 (
    echo.
    echo ========================================
    echo Configuration Complete!
    echo ========================================
    echo.
    echo You can now run: flutter run -d chrome
    echo.
) else (
    echo.
    echo Configuration failed. Please check the errors above.
    echo.
)

pause

