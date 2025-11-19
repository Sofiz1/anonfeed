# New Login Screen - Visual Guide

## Sign In Tab (Default)

```
┌────────────────────────────────────┐
│                                    │
│          [A] AnonFeed              │ ← Logo
│                                    │
│         ANONFEED (big text)        │
│   Share your thoughts anonymously  │
│                                    │
│  ┌──────────────────────────────┐  │
│  │ Email                    [✉]  │  │
│  └──────────────────────────────┘  │
│  ┌──────────────────────────────┐  │
│  │ Password                 [🔒]  │  │
│  └──────────────────────────────┘  │
│                                    │
│        [   SIGN IN BUTTON   ]      │
│                                    │
│  Don't have account? Sign Up      │ ← Tap to switch
│                                    │
│      ────── OR ──────            │
│                                    │
│  [  Continue with Google  ]        │
│                                    │
│  By continuing you agree to       │
│  Terms & Privacy Policy           │
│                                    │
└────────────────────────────────────┘
```

## Sign Up Tab (After clicking "Sign Up")

```
┌────────────────────────────────────┐
│                                    │
│          [A] AnonFeed              │
│                                    │
│         ANONFEED (big text)        │
│   Share your thoughts anonymously  │
│                                    │
│  ┌──────────────────────────────┐  │
│  │ Username                 [👤]  │  │
│  └──────────────────────────────┘  │
│  ┌──────────────────────────────┐  │
│  │ Email                    [✉]  │  │
│  └──────────────────────────────┘  │
│  ┌──────────────────────────────┐  │
│  │ Password (min 6)         [🔒]  │  │
│  └──────────────────────────────┘  │
│                                    │
│       [   SIGN UP BUTTON   ]       │
│                                    │
│  Already have account? Sign In    │ ← Tap to switch
│                                    │
│      ────── OR ──────            │
│                                    │
│  [  Continue with Google  ]        │
│                                    │
│  By continuing you agree to       │
│  Terms & Privacy Policy           │
│                                    │
└────────────────────────────────────┘
```

## Colors & Styling

- **Background**: Orange gradient (deepOrange.shade400 → deepOrange.shade700)
- **Logo background**: White
- **Input fields**: White background with dark text
- **Buttons**: White with deepOrange text (rounded)
- **Text**: White/light colors for contrast

## Features

### Smart Form Validation

✅ **Username (Sign Up only)**
- Required
- Minimum 3 characters
- Shows error: "Username must be at least 3 characters"

✅ **Email**
- Required
- Must contain @
- Shows error: "Enter a valid email"

✅ **Password**
- Required
- Minimum 6 characters (Sign Up)
- Shows error: "Password must be at least 6 characters"

### Loading State

When authenticating, all buttons are replaced with:
```
    ⟳ (Loading spinner)
```

### Error Handling

If authentication fails, shows dialog:
```
┌──────────────────────────────────┐
│ ⚠️ Error                         │
├──────────────────────────────────┤
│ [Error message here]             │
│                                  │
│                    [   OK   ]    │
└──────────────────────────────────┘
```

Common errors explained:
- "Weak password" → Use 6+ characters
- "Email already in use" → Try Sign In instead
- "User not found" → Try Sign Up first
- "Wrong password" → Check password
- "Network error" → Check internet

## Keyboard Behavior

- Email field: Shows email keyboard (@ key visible)
- Password field: Hides typed text (•••••)
- All fields dismiss keyboard on submit

## Responsive Design

- Works on small screens (iPhone)
- Uses SingleChildScrollView for scrolling
- Padding prevents text cutoff
- Centered layout

## Accessibility

- Clear labels for all fields
- Obvious button purposes
- Color contrast meets standards
- Toggle links are tappable
- Error messages are specific

