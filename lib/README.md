# Firebase Auth App — Flutter MVVM

Full Firebase Email/Password Authentication + Firestore, built with clean MVVM + Provider.

---

## 📁 Project Structure

```
lib/
├── main.dart
├── app/
│   └── app.dart                        # MultiProvider root + AuthGate
├── core/
│   ├── constants/app_strings.dart
│   └── errors/app_exception.dart
├── data/
│   ├── models/user_model.dart
│   └── repositories/auth_repository_impl.dart
├── domain/
│   └── repositories/auth_repository.dart   # Abstract interface
└── features/
    ├── auth/
    │   ├── view/
    │   │   ├── login_screen.dart
    │   │   └── signup_screen.dart
    │   └── viewmodel/
    │       └── auth_viewmodel.dart
    └── profile/
        └── view/
            └── profile_screen.dart
```

---

## 🔥 Firebase Setup (Step by Step)

### 1. Create a Firebase Project

1. Go to [https://console.firebase.google.com](https://console.firebase.google.com)
2. Click **Add project** → give it a name → Continue
3. Disable Google Analytics (optional) → **Create project**

---

### 2. Enable Email/Password Authentication

1. In Firebase Console → **Authentication** → **Get started**
2. Under **Sign-in method** → click **Email/Password**
3. Toggle **Enable** → **Save**

---

### 3. Create Firestore Database

1. In Firebase Console → **Firestore Database** → **Create database**
2. Choose **Start in test mode** (for development)
3. Select a region → **Done**

Firestore Security Rules (test mode — update before production):
```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
  }
}
```

---

### 4. Connect Flutter to Firebase

Install the FlutterFire CLI:
```bash
dart pub global activate flutterfire_cli
```

Run configuration (from project root):
```bash
flutterfire configure
```

This generates `lib/firebase_options.dart` automatically.

Then in `lib/main.dart`, uncomment:
```dart
import 'firebase_options.dart';
// ...
await Firebase.initializeApp(
  options: DefaultFirebaseOptions.currentPlatform,
);
```

---

### 5. Install Dependencies

```bash
flutter pub get
```

---

### 6. Run the App

```bash
flutter run
```

---

## ✅ Features

| Feature | Status |
|---|---|
| Firebase Email/Password Sign Up | ✅ |
| Firebase Login | ✅ |
| Store user (name + email) in Firestore | ✅ |
| Retrieve & display Firestore data on Profile | ✅ |
| Persistent session (stays logged in on restart) | ✅ |
| Logout | ✅ |
| Form validation | ✅ |
| Meaningful error messages | ✅ |
| MVVM + Provider architecture | ✅ |

---

## 🏗 Architecture

```
View  ←→  AuthViewModel  ←→  AuthRepository (interface)
                                    ↕
                          AuthRepositoryImpl
                           ↙            ↘
                  FirebaseAuth      Firestore
```
