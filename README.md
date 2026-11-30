# Smart Campus App

A Flutter app built for the Mobile Computing final project. Students can follow
live campus announcements, manage their class schedule (even offline), check the
current campus weather and manage their profile.

## Features

- **Accounts:** register, log in and log out with email and password. The user
  stays signed in after reopening the app, and failed attempts show clear error
  messages.
- **Profile:** view and edit your name and photo URL. If there is no photo, or it
  fails to load, your initials are shown.
- **Announcements:** a live list that updates instantly. Announcements can be
  added, edited and deleted inside the app.
- **Class schedule:** add, edit and delete classes (course, day, time, room). It
  is stored on the device and works in airplane mode.
- **Campus weather:** live temperature, humidity and wind speed, with a loading
  indicator, error messages and a retry button.
- **Light and dark theme:** switch with the half-circle button on the Campus tab.
  The choice is restored when the app restarts.
- **Accessibility:** higher-contrast colors, and scrolling layouts that follow the
  device font size.

## Screens

Login, Register, Announcements, Schedule, Campus Info and Profile. After login,
a bottom navigation bar switches between the last four.

## Technology

| Part | Technology | Package |
| --- | --- | --- |
| UI and navigation | Flutter (Material) | `material_ui` |
| Authentication | Firebase Authentication | `firebase_auth` |
| User profile | Cloud Firestore | `cloud_firestore` |
| Announcements | Firebase Realtime Database | `firebase_database` |
| Offline schedule | Hive Community Edition | `hive_ce`, `hive_ce_flutter` |
| App settings | SharedPreferences | `shared_preferences` |
| Weather | [Open-Meteo](https://open-meteo.com/) REST API (no API key) | `http` |

## Project structure

```
lib/
  main.dart      App startup (Firebase, theme, local storage)
  models/        Announcement, ClassItem, Weather
  services/      Authentication, users, announcements, schedule, weather, settings
  screens/       App screens and dialogs
  widgets/       Profile avatar
  theme/         Light and dark themes
  hive/          Hive adapters (generated)
  dev/           Starters for testing one screen on its own
```

## Setup and run

Requirements: Flutter 3.47 or newer, Git, and an Android device or emulator (or
Chrome).

```bash
git clone https://github.com/sabrina292004/smart-campus.git
cd smart-campus
flutter pub get
flutter run
```

The Firebase configuration files are included, so the app connects to the team's
Firebase project. To use your own project, replace `lib/firebase_options.dart`
and `android/app/google-services.json`, enable Email/Password sign-in, and create
a Firestore database and a Realtime Database.

On Windows, turn on **Developer Mode** so Flutter can build plugins. The first
Android build downloads extra tools and can take several minutes.

### Test one screen on its own

```bash
flutter run -d chrome -t lib/dev/weather_dev_main.dart
flutter run -d chrome -t lib/dev/schedule_dev_main.dart
```

## Credits

Weather data by [Open-Meteo.com](https://open-meteo.com/), licensed under
[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
