# Firebase Setup Instructions for Flutter Auth Demo

Since you are already familiar with creating a Firebase project and enabling the Email/Password provider, this guide focuses on integrating it into your Flutter application using the `flutterfire` CLI, which is the recommended approach.

## 1. Prerequisites
Ensure you have the Firebase CLI installed and logged in:
```bash
npm install -g firebase-tools
firebase login
```

## 2. Install FlutterFire CLI
If you haven't already, install the FlutterFire CLI globally:
```bash
dart pub global activate flutterfire_cli
```

## 3. Configure Firebase for the App
Run the configuration command in the root of your Flutter project. This will automatically create the specific platform apps (iOS, Android, Web, macOS) in your Firebase Console and generate the `firebase_options.dart` file.

```bash
flutterfire configure
```
*   Select your existing Firebase project (or create a new one if you haven't).
*   Select the platforms you want to support (Android, iOS, macOS, Web).

## 4. Add Dependencies
Add the core Firebase plugin and the Authentication plugin:

```bash
flutter pub add firebase_core firebase_auth
```

## 5. Initialize Firebase
Modify your `lib/main.dart` to initialize Firebase before running the app.

```dart
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}
```

## 6. Enable Authentication
(Just as a reminder)
1.  Go to the [Firebase Console](https://console.firebase.google.com/).
2.  Select your project.
3.  Go to **Authentication** > **Sign-in method**.
4.  Enable **Email/Password**.

## 7. Platform Specifics (Verification)

*   **Android:**
    *   Ensure your `minSdkVersion` in `android/app/build.gradle` is at least 19 (21 or higher is recommended for some Firebase features, though 19 is the minimum for `firebase_auth`).
    *   Ensure you have the `google-services.json` (The CLI handles this, but verify it exists in `android/app/`).

*   **iOS / macOS:**
    *   Ensure `GoogleService-Info.plist` exists in `ios/Runner/` and `macos/Runner/` (The CLI handles this).
    *   If you plan to use social auth later, you might need to add URL schemes to `Info.plist`, but for Email/Password, the default setup is usually sufficient.

## 8. Obtaining the ID Token
To authenticate with your Dart backend later, you will need the ID token after a user logs in:

```dart
final user = FirebaseAuth.instance.currentUser;
final idToken = await user?.getIdToken();
print("ID Token: $idToken");
// Send this token to your Dart backend in the Authorization header
```
