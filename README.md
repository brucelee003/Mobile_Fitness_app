# Fitness Tracker App

A modern, responsive, and premium fitness tracking application built with Flutter.

## Features Included
1. **User Authentication UI**: Login and Splash screens with social login placeholders.
2. **Dashboard (Home)**: Daily steps, calories, workout time, BMI summary, water tracker.
3. **Activity Tracker**: Step tracking UI with a beautiful circular indicator and weekly bar charts.
4. **Workout Timer**: Interactive timer for different workout types (Running, Cycling, Gym, Yoga).
5. **Analytics**: Beautiful charts using `fl_chart` for tracking calories, BMI calculator and meal categories.
6. **Profile**: Achievement badges, stats, and settings overview.

## Tech Stack
- Flutter (Material 3 UI)
- `provider` for state management architecture (folders ready)
- `firebase_core`, `firebase_auth`, `cloud_firestore` (Integration ready)
- `fl_chart` for analytics
- `google_fonts` for modern typography
- `font_awesome_flutter` for premium iconography

## Next Steps: Firebase Setup
To make the application fully functional with a backend:
1. Create a project on [Firebase Console](https://console.firebase.google.com/).
2. Add an Android/iOS app to your Firebase project.
3. Download the `google-services.json` (for Android) and `GoogleService-Info.plist` (for iOS).
4. Place them in the respective directories:
   - `android/app/google-services.json`
   - `ios/Runner/GoogleService-Info.plist`
5. Uncomment and finalize the authentication logic in `lib/screens/login_screen.dart` and `lib/main.dart`.
