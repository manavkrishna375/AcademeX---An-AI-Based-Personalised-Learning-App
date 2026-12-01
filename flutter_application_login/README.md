# AcademeX – Personalised Learning App

AcademeX is a Flutter learning application backed by Firebase Authentication and Cloud Firestore. The login project includes account registration/sign-in, course selection, quizzes, learning resources and an admin content workflow.

## Project location

Run commands from the `flutter_application_login` directory.

## Requirements

- Flutter SDK compatible with Dart 3.3 or later
- A configured Firebase project
- Android Studio / Xcode for mobile builds, or Chrome for web

## Setup

1. Install Flutter and verify the installation with `flutter doctor`.
2. Open a terminal in `flutter_application_login`.
3. Install packages:

   ```bash
   flutter pub get
   ```

4. Confirm that the Firebase project configuration matches your own Firebase project:
   - Web: the `FirebaseOptions` in `lib/main.dart`
   - Android/iOS: native Firebase configuration files generated for your app
5. Enable Email/Password sign-in in Firebase Authentication.
6. Create/confirm the Firestore collections and rules required by the app:
   - `users`
   - `COURSES`
   - `QUESTIONS`

## Run

Web:

```bash
flutter run -d chrome
```

Android (with a connected device or emulator):

```bash
flutter run
```

## Verify before release

```bash
flutter analyze
flutter test
```

## Firebase security

Firebase client configuration is not a substitute for access control. Configure Firestore Security Rules so users can only read/write their own profile and only trusted administrator accounts can manage `COURSES` and `QUESTIONS`. The admin UI now checks for a Firebase custom claim named `admin`, but Firestore Security Rules must independently enforce the same role. Set the custom claim only from a trusted server environment (for example, Firebase Admin SDK); never let a client app grant itself admin access.

## Upgrade notes

- App startup waits for Firebase initialization on web and mobile.
- The root screen follows Firebase Authentication state.
- Sign-in and sign-up validate inputs and display authentication errors.
- User profiles are stored under the Firebase Auth UID to avoid duplicate profile documents.
- Firestore category/question methods are asynchronous and validate their inputs.
- Existing course quiz routes are registered in the root application router.

The current web Firebase project ID is `academex-dfa37`. Replace the configuration with Firebase-generated settings if you use a different project.
