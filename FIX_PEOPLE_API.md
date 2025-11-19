# Fix: Enable People API

## The Error
```
People API has not been used in project 511184951228 before or it is disabled.
```

## Quick Fix (1 minute):

1. **Click this link to enable People API**:
   https://console.developers.google.com/apis/api/people.googleapis.com/overview?project=511184951228

2. **Click the "Enable" button**

3. **Wait 1-2 minutes** for the API to activate

4. **Try signing in again** - it should work!

## What This Does
The People API is used by Google Sign-In to get user profile information (name, photo, etc.). Enabling it allows the sign-in to work properly.

## Alternative
The code has been updated to use minimal scopes, but enabling the API is still recommended for full functionality.

