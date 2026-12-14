# Project Demo Recording Guide

Record the running Flutter app in Chrome. Aim for a short walkthrough of about 60–90 seconds.

## Suggested walkthrough

1. **Login screen:** Show the email and password fields and the Forgot Password link.
2. **Sign-up:** Open the Create Account screen and show the name, email, and password fields. You can use a test account.
3. **Successful sign-up:** Show that the newly created account opens the authenticated home screen.
4. **Profile details:** Show the name and email loaded from Cloud Firestore.
5. **Logout:** Press Logout and show that the app returns to the login screen.
6. **Password reset (optional):** Show the reset screen and send a reset email to an account you control.

## Recording on Windows

1. Run the project in Chrome with `flutter run -d chrome`.
2. Press `Windows + Alt + R` to start recording with Xbox Game Bar.
3. Demonstrate the steps above.
4. Press `Windows + Alt + R` again to stop recording. The recording is normally saved under **Videos/Captures**.
5. Upload the video to YouTube as **Unlisted** or keep it as an MP4 file.
6. Add the video URL to the **Demo video** section in `README.md`.

## Add an MP4 file to this repository (optional)

You can put the recording in a folder named `demo`, for example `demo/flutter-firebase-auth-demo.mp4`, then commit and push it. Video files can make a Git repository large, so an unlisted YouTube link is usually better.

**Privacy:** Use a test account and avoid showing personal email addresses, passwords, inbox contents, or Firebase console credentials in the recording.
