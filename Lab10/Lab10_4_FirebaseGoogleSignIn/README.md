# Lab 10.4 Firebase Google Sign-In

## Setup Instructions

1.  **Firebase Console**: Create a new project at [Firebase Console](https://console.firebase.google.com/).
2.  **Add Android App**: Register your app with package name (likely `com.example.lab10_4_firebase_google_sign_in`).
3.  **SHA-1 Key**:
    - Run `./gradlew signingReport` in the `android` folder to get your SHA-1 key.
    - Add this key to your Firebase project settings.
4.  **google-services.json**:
    - Download `google-services.json` from Firebase.
    - Place it in `android/app/`.
5.  **Google Sign-In**: Enable "Google" in the Authentication -> Sign-in method section of Firebase Console.

## How to Run
- Ensure you have a connected device or emulator with Play Services.
- Run `flutter run`.
