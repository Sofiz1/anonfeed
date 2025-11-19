#!/bin/bash

echo "========================================"
echo "  Deploying AnonFeed to Firebase Hosting"
echo "========================================"
echo ""

echo "Step 1: Building Flutter web app..."
flutter build web --release
if [ $? -ne 0 ]; then
    echo "ERROR: Flutter build failed!"
    exit 1
fi

echo ""
echo "Step 2: Deploying Firestore rules..."
firebase deploy --only firestore:rules
if [ $? -ne 0 ]; then
    echo "WARNING: Firestore rules deployment failed. Continuing anyway..."
fi

echo ""
echo "Step 3: Deploying to Firebase Hosting..."
firebase deploy --only hosting
if [ $? -ne 0 ]; then
    echo "ERROR: Deployment failed!"
    exit 1
fi

echo ""
echo "========================================"
echo "  Deployment Complete!"
echo "========================================"
echo ""
echo "Your app should be live at:"
echo "https://anonfeed-2a2a1.web.app"
echo "https://anonfeed-2a2a1.firebaseapp.com"
echo ""

