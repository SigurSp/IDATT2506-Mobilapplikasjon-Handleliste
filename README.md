# todo_shopping_app

A small Flutter shopping / todo list application.

Repository: https://github.com/SigurSp/IDATT2506-mobilapplikasjon-Handleliste-prosjekt

## Overview

This is a simple Flutter app for a shopping/todo list. The app's entry point is `lib/main.dart` and it uses local storage via the files in `lib/data` and models in `lib/models`.

## Requirements

- Flutter SDK (stable channel). This project was developed with Flutter 3.35.7.
- Dart (bundled with Flutter).
- Android SDK (for Android builds) and Android Studio (recommended) or IntelliJ with android plugins.
- Java JDK 17 or newer (for Android tooling).
- A connected device or emulator to run the app.

Run `flutter doctor` and resolve any reported issues before proceeding.

## Setup

1. Clone the repository:

```bash
git clone https://github.com/SigurSp/IDATT2506-Mobilapplikasjon-Handleliste.git
```

2. Change into the project directory:

```bash
cd IDATT2506-mobilapplikasjon-Handleliste-prosjekt/todo_shopping_app
```

3. Fetch Flutter dependencies:

```bash
flutter pub get
```

4. (Android) Make sure Android SDK/platform-tools are installed and environment variables are set (`ANDROID_SDK_ROOT` or `ANDROID_HOME`). If you haven't accepted Android licenses:

```bash
flutter doctor --android-licenses
```

5. (Optional) Open the project in Android Studio or IntelliJ IDEA and let the IDE index packages.

## Start the application

- Run on the default connected device:

```bash
flutter run
```

- Run on a specific device/emulator:

```bash
flutter devices
flutter run -d <device-id>
```

- Launch an Android emulator (if not running):

```bash
flutter emulators
flutter emulators --launch <emulator-id>
flutter run
```

- From the IDE: open `lib/main.dart` and use Run/Debug controls (the app's main widget is `ShoppingApp` in `lib/main.dart`).

## Tests 

- Run unit/widget tests:

```bash
flutter test
```


