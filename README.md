# Smart Campus App

A Flutter mobile application for the Mobile Computing final project. Students can
manage their weekly class schedule offline, follow live campus announcements,
view live campus information from a public REST API, and manage their profile
and app theme securely.

## Features

1. **Flutter UI & Navigation**: 5+ screens (Login, Home, Schedule,
   Announcements, Campus Info, Profile) with bottom navigation and accessible
   text scaling.
2. **Firebase Authentication**: Email/password registration, login, logout,
   persistent sessions, and clear error messages.
3. **Firebase Firestore (User Profile)**: `users/{uid}` document storing
   `name`, `email`, `photoUrl`, and `createdAt`, with initials fallback and
   in-app editing.
4. **Firebase Realtime Database (Campus Announcements)**: Live-updating list of
   campus announcements (`title`, `body`, `timestamp`) without refreshing.
5. **Offline Schedule (Hive CE) & Settings (SharedPreferences)**: Local class
   schedule (`courseName`, `day`, `time`, `room`) with add, edit, and delete
   working 100% offline, plus persisted theme mode via `SharedPreferences`.
6. **External REST API (Campus Info)**: Live data fetched with `http`, parsed
   into a Dart model, with loading and error states.

## Tech Stack

| Component | Technology | Package(s) |
| --- | --- | --- |
| UI & Navigation | Flutter (Material 3) | `flutter`, `material_ui` |
| Authentication | Firebase Authentication | `firebase_core`, `firebase_auth` |
| User Profile | Cloud Firestore | `cloud_firestore` |
| Announcements | Firebase Realtime Database | `firebase_database` |
| Offline Schedule | Hive Community Edition | `hive_ce`, `hive_ce_flutter` |
| App Settings | SharedPreferences | `shared_preferences` |
| External Data | Public REST API | `http` *(Person D)* |

## Team Roles

| Member | Focus | Branch | Key Files |
| --- | --- | --- | --- |
| Person A | Auth + Firestore Profile + Theme Controller | `profile` | `lib/screens/profile_screen.dart`, `lib/services/settings_service.dart` |
| Person B | Announcements + Bottom Nav | `announcements` | `lib/screens/home_shell.dart`, `lib/screens/announcements_screen.dart` |
| Person C | Offline Schedule (Hive) + README | `schedule` | `lib/screens/schedule_screen.dart`, `lib/services/schedule_storage.dart` |
| Person D | REST API + Light/Dark Theme + Report | `api-theme` | `lib/screens/campus_info_screen.dart`, `lib/theme/app_theme.dart` |

## Setup & Run

```bash
git clone https://github.com/sabrina292004/smart-campus.git
cd smart-campus
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

> **Android Gradle Note:** If an Android build fails with a Kotlin cache error,
> verify that `android/gradle.properties` contains `kotlin.incremental=false`.

### Run the Offline Schedule Slice Alone

```bash
flutter run -d chrome -t lib/dev/schedule_dev_main.dart
```

## Integration Notes (For Person B & Person D)

- **Person B (`lib/screens/home_shell.dart`):** Import `ScheduleScreen` from
  `screens/schedule_screen.dart` and use `const ScheduleScreen()`.
- **Person D (`lib/main.dart`):**
  1. Call `await initScheduleStorage();` and `await ThemeController.instance.load();`
     before `runApp(...)`.
  2. Wrap `MaterialApp` in `ListenableBuilder(listenable: ThemeController.instance, ...)`
     and set `themeMode: ThemeController.instance.mode`.
