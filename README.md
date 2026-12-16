# Flutter Firebase Authentication App

A Flutter application that provides email-and-password authentication with Firebase. Users can create an account, sign in, reset a forgotten password, view their profile, and sign out.

## Features

- **Create account:** Register with a name, email address, password, and password confirmation.
- **Form validation:** Check required fields, email format, minimum password length, and password confirmation before submitting.
- **Password visibility:** Show or hide password fields while entering credentials.
- **Sign in:** Authenticate using Firebase Email/Password Authentication.
- **Password recovery:** Send a password-reset link and display a confirmation message asking the user to check their email.
- **Friendly error messages:** Display validation and authentication feedback beside the relevant form fields.
- **Authentication state:** Automatically show the login or home screen based on the current Firebase session.
- **User profile:** Save and retrieve profile information from Cloud Firestore.
- **Retry profile loading:** Retry the profile request if the profile cannot be loaded.
- **Sign out:** End the current Firebase session from the home screen.

## Tech stack

- Flutter
- Dart
- Firebase Core
- Firebase Authentication
- Cloud Firestore

## Project structure

The application code is organized by responsibility:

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
```

- **main.dart:** Initializes Flutter and Firebase before starting the application.
- **app.dart:** Configures the application theme and authentication-state navigation.
- **screens/:** Contains the login, registration, password recovery, and home screens.
- **services/auth_service.dart:** Keeps Firebase Authentication and Firestore operations separate from the UI.
- **widgets/auth_button.dart:** Provides a reusable, consistently styled authentication button.

## Authentication flow

### 1. Create an account

The registration screen validates the user's name, email, password, and confirmation password. The email is trimmed before it is sent to Firebase. Password values are passed unchanged, so intentional leading or trailing spaces are preserved.

Firebase Authentication creates the account. The app then updates the user's display name and stores the profile in the Firestore `users` collection, using the Firebase UID as the document ID.

### 2. Sign in

The login screen validates the email and password fields, then calls Firebase Authentication's email-and-password sign-in method. Authentication errors are translated into readable messages.

### 3. Authentication state

The app listens to `FirebaseAuth.instance.authStateChanges()`. When a user is signed in, the home screen is displayed; otherwise, the login screen is shown.

### 4. Reset a forgotten password

The password recovery screen validates the email address and calls Firebase Authentication's password-reset email method. After the request succeeds, the screen confirms that the user should check their inbox and spam folder.

### 5. Load the profile

The home screen retrieves the signed-in user's document from the Firestore `users` collection. If the request fails or no profile document is available, the user can retry loading it.

### 6. Sign out

The logout action calls Firebase Authentication's sign-out method. The authentication-state listener then returns the user to the login screen.

## Firebase setup

### Requirements

- Flutter SDK
- A Firebase project
- Firebase CLI
- FlutterFire CLI

### Configure the project

1. Clone this repository and open the project directory.
2. Install the Flutter dependencies:

   ```bash
   flutter pub get
   ```

3. Connect the app to your Firebase project. If configuring a new Firebase project, run:

   ```bash
   flutterfire configure
   ```

4. In the Firebase Console, enable **Email/Password** under **Authentication → Sign-in method**.
5. Create a Cloud Firestore database.
6. Configure Firestore security rules so authenticated users can read and write only their own `users/{uid}` document. Do not use open read/write rules in a production app.

## Run the application

To run the app in Chrome:

```bash
flutter run -d chrome
```

To check the project for Dart and Flutter issues:

```bash
flutter analyze
```

## Demo

[Watch the application demo](demo/flutter-firebase-auth-demo.mp4)

The demo shows the authentication screens and the signed-in home screen.

## Developer

**Krishna Kumar**

Flutter Firebase Authentication Project
