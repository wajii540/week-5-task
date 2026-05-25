# Week 5 Tasks - Firebase Authentication App

A Flutter application demonstrating user authentication with Firebase. This project includes login and signup functionality integrated with Firebase Authentication and Cloud Firestore.

## Features

- **Firebase Authentication**: Secure user login and signup
- **Cloud Firestore Integration**: Store and manage user data
- **Material Design 3**: Modern UI with Material Design 3 theme
- **Cross-Platform**: Runs on Android, iOS, Web, Windows, macOS, and Linux

## Project Structure

```
lib/
├── main.dart              # App entry point with Firebase initialization
├── myapp.dart             # Root widget and app configuration
└── pages/
    ├── login_page.dart    # User login interface
    └── signup_page.dart   # User registration interface
```

## Prerequisites

- Flutter SDK: ^3.10.4
- Dart SDK
- Firebase account with a configured project

## Setup Instructions

### 1. Flutter Setup

```bash
flutter pub get
```

### 2. Firebase Configuration

The app is pre-configured with Firebase credentials for the "week-5-task-dd61c" project. The following services are configured:
- **Firebase Auth**: For user authentication
- **Cloud Firestore**: For user data storage
- **Firebase Core**: For Firebase initialization

### 3. Run the App

```bash
flutter run
```

## Dependencies

- **firebase_core**: ^4.9.0 - Firebase core initialization
- **cloud_firestore**: ^6.4.1 - Cloud database
- **firebase_auth**: ^6.5.1 - User authentication
- **cupertino_icons**: ^1.0.8 - iOS-style icons
- **flutter_lints**: ^6.0.0 - Code analysis

## Build

### Android
```bash
flutter build apk
# or for app bundle
flutter build appbundle
```

### iOS
```bash
flutter build ios
```

### Web
```bash
flutter build web
```

## File Structure

- `android/` - Android-specific files and Gradle configuration
- `ios/` - iOS-specific files and Xcode configuration
- `linux/` - Linux desktop build files
- `macos/` - macOS desktop build files
- `windows/` - Windows desktop build files
- `web/` - Web build files
- `lib/` - Dart source code
- `test/` - Widget tests

## Testing

```bash
flutter test
```

## Troubleshooting

If you encounter Firebase initialization issues:
1. Ensure your device has internet connectivity
2. Verify Firebase credentials in `main.dart`
3. Check that the Firebase project is active in the Firebase Console

## Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [Firebase Documentation](https://firebase.google.com/docs)
- [Firebase Auth for Flutter](https://firebase.flutter.dev/docs/auth/overview/)
- [Cloud Firestore for Flutter](https://firebase.flutter.dev/docs/firestore/overview/)

## Author

Internship Task - Week 5
