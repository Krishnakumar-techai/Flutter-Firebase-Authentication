# Flutter Firebase Authentication App

A user authentication application built with **Flutter** and **Firebase**. It demonstrates account registration, email/password login, password recovery, authentication session handling, user profile storage, and logout.

## Features

- **Sign up:** Create an account with a name, email address, and password.
- **Login:** Authenticate with Firebase Email/Password Authentication.
- **Forgot password:** Request a password reset email.
- **Authentication gate:** Listen to the user's authentication state and show the appropriate screen.
- **User profile:** Display the signed-in user's details.
- **Cloud Firestore:** Store and retrieve user profile data.
- **Logout:** Sign out of the current session.
- **Input validation and error feedback:** Provide feedback for invalid or unsuccessful form submissions.

## Technologies

- Flutter and Dart
- Firebase Core
- Firebase Authentication
- Cloud Firestore
- Visual Studio Code

## How it is implemented

### 1. Firebase initialization
The app initializes Firebase when it starts, using the generated `firebase_options.dart` configuration file.

### 2. Registration
The sign-up flow creates an account with Firebase Authentication. After account creation, the app updates the Firebase user's display name and writes the user's profile information to the Firestore `users` collection, keyed by the Firebase UID.

### 3. Login
The login form uses Firebase Authentication's email/password sign-in method. Firebase validates the credentials and establishes the authenticated session.

### 4. Authentication state
An authentication gate listens to `FirebaseAuth.instance.authStateChanges()`. It displays the authenticated home screen when a user is signed in, and the login screen when no user is signed in.

### 5. Password recovery
The forgot-password flow calls Firebase Authentication's password-reset email function for the entered email address.

### 6. User profile storage
Cloud Firestore stores and retrieves profile information such as the user's name, email, and account creation timestamp. The user document ID is the authenticated user's UID.

### 7. Logout
The logout action calls Firebase Authentication's sign-out method. The authentication-state listener then returns the app to the login screen.

## Run locally

### Prerequisites
- Flutter SDK
- A Firebase project
- Firebase CLI and FlutterFire CLI (for configuring a new environment)

### Setup
1. Clone this repository.
2. From the project directory, run:

   ```bash
   flutter pub get
   ```

3. Configure the app with your Firebase project. If using your own Firebase project, run `flutterfire configure` and enable **Email/Password** under Firebase Authentication.
4. Create a Cloud Firestore database and apply appropriate security rules. For per-user profile documents, restrict reads and writes so an authenticated user can access only their own `users/{uid}` document.
5. Run the web app in Chrome:

   ```bash
   flutter run -d chrome
   ```

## Demo video

**Demo recording:** To be added.

After recording a walkthrough of registration, login, password reset, the home screen/profile, and logout, upload the video (for example, as an unlisted YouTube video) and replace this section with the video link:

[Watch the project demo](ADD_DEMO_VIDEO_LINK_HERE)

## Developer

**Krishna Kumar**

Flutter Firebase Authentication Project
