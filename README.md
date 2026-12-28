# Flutter Firebase Authentication App

A Flutter application with Firebase email/password authentication and a personal profile dashboard backed by Cloud Firestore.

## Features

- Account registration with name, email, password, and confirmation.
- Form validation and show/hide password controls.
- Firebase email/password sign-in and password recovery.
- Authentication-state routing between login and dashboard.
- Profile dashboard showing name, email, account UID, and member-since date.
- Edit the profile display name in Firebase Authentication and Cloud Firestore.
- Repair a missing UID-keyed Firestore profile using the signed-in Firebase Authentication account.
- Password reset from account settings.
- Retry profile loading and clear error guidance.
- Sign-out confirmation.

## Tech stack

- Flutter and Dart
- Firebase Core
- Firebase Authentication
- Cloud Firestore

## Project structure

```text
lib/
├── main.dart
├── app.dart
├── firebase_options.dart
├── screens/
│   ├── login_screen.dart
│   ├── signup_screen.dart
│   ├── forgot_password_screen.dart
│   └── home_screen.dart
├── services/
│   └── auth_service.dart
└── widgets/
    └── auth_button.dart
firestore.rules
firebase.json
```

## Firestore data model

Each profile is stored at `users/{firebaseAuthUid}` with `uid`, `name`, `email`, `createdAt`, and `updatedAt` fields.

When a signed-in account has no profile document at its UID, the app creates one from Firebase Authentication details. This does not automatically migrate unrelated Auto-ID documents. Verify ownership before manually copying data from an older document.

## Firebase setup

1. Enable **Email/Password** under Firebase Console → Authentication → Sign-in method.
2. Create a Cloud Firestore database.
3. Deploy the included rules:

   ```bash
   firebase deploy --only firestore:rules
   ```

   Or copy `firestore.rules` into Firestore Database → Rules and publish.

The rules let each signed-in user access only `users/{their own UID}`. Do not use open read/write rules in production.

## Run

```bash
flutter pub get
flutter run
```

Run static analysis with:

```bash
flutter analyze
```

## Demo

[Watch the application demo](demo/flutter-firebase-auth-demo.mp4)

## Developer

**Krishna Kumar**
