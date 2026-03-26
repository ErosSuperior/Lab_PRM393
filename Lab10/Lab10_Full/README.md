# Lab 10 Full - Integrated Authentication & Notifications

This project integrates all features from Lab 10 into a single application.

## Features
- **Splash Screen**: Checks for existing session on startup.
- **API Login**: Real authentication using [DummyJSON](https://dummyjson.com/docs/auth).
- **Google Sign-In**: Integrated via Firebase Authentication.
- **Session Persistence**: Uses `SharedPreferences` to keep users logged in.
- **Local Notifications**: Triggers a notification upon successful login (LO7).

## Setup
1.  **Firebase**: Add `google-services.json` to `android/app/`.
2.  **Permissions**: Notification permission requested at runtime (Android 13+).
3.  **Run**: `flutter run`.

## Test Accounts
- **API**: `emilys` / `emilyspass`
- **Google**: Use any valid Google account.
