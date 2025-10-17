# Sample Flutter App (MVVM, i18n, Multi-Platform)

This is a sample Flutter application demonstrating:

- MVVM architecture using `provider`
- Login flow (username/password) with redirect to a dashboard
- Dashboard with basic stats and a dummy price graph (`fl_chart`)
- Logout from the Home screen menu
- Localizations for English and Hindi using `gen-l10n`
- Runs on Android, iOS, macOS, and Windows

## Requirements

- Flutter (stable channel) installed and on PATH
- Xcode for iOS/macOS builds (macOS only)
- Android SDK/Studio for Android builds
- Visual Studio (C++ Desktop) for Windows builds (Windows only)

## Getting Started

```bash
cd /Users/techment/Documents/Projects/ci-sample-project/1111_sample_flutter_1111
flutter pub get
flutter run
```

Pick the target device in the device selector. The app supports mobile, macOS, and Windows.

## Features

- Login with username/password (fake auth)
- Router guard redirects unauthenticated users to `/login`
- After successful login, navigate to `/home`
- Home shows dummy metrics and a line chart
- Logout available from the AppBar menu on Home
- Localization: English (`en`) and Hindi (`hi`)

## Architecture

MVVM with `provider`:

- `lib/services/` — data/services (e.g., `AuthService`)
- `lib/viewmodels/` — `ChangeNotifier` view models (e.g., `AuthViewModel`)
- `lib/views/` — screens/pages (e.g., `LoginView`, `HomeView`)
- `lib/widgets/` — reusable widgets (e.g., `PriceChart`)

Routing is handled via `go_router` and configured in `lib/app.dart` with an auth redirect.

## Localization

ARB files live in the `l10n/` directory:

- `l10n/app_en.arb` — English
- `l10n/app_hi.arb` — Hindi

Generated localization code is emitted to `lib/l10n/`. The app is configured via `pubspec.yaml`:

```yaml
l10n:
  arb-dir: l10n
  template-arb-file: app_en.arb
  output-localization-file: app_localizations.dart
  output-class: AppLocalizations
  output-dir: lib/l10n
  synthetic-package: false
```

If you change the ARB files, regenerate:

```bash
flutter gen-l10n --arb-dir=l10n --output-dir=lib/l10n
```

## Key Files

- `lib/app.dart` — App bootstrap with providers, router, theme, and localization
- `lib/main.dart` — Entry point calling `MyApp`
- `lib/services/auth_service.dart` — Fake authentication service
- `lib/viewmodels/auth_view_model.dart` — Auth state and actions
- `lib/views/login_view.dart` — Login screen
- `lib/views/home_view.dart` — Dashboard screen with stats and logout
- `lib/widgets/price_chart.dart` — Dummy line chart

## Running Tests

```bash
flutter test
```

## CI/CD (Android APK Artifact)

This repo includes a GitHub Actions workflow that builds Release artifacts and uploads them on each push/PR to `main`.

- Workflow: `.github/workflows/build-artifacts.yml`
- Artifacts:
  - `build/app/outputs/flutter-apk/app-release.apk`
  - `build/app/outputs/bundle/release/app-release.aab` (optional)

To trigger manually, use the "Run workflow" button under the Actions tab.

Notes:
- APK is unsigned. For signing, add a keystore and Gradle signing config, then pass `--release` with signing or configure in `android/app/build.gradle.kts`.

## Platform Notes

- iOS/macOS: Ensure correct signing if building on device. The sample uses default settings suitable for simulator.
- Windows: Requires C++ Desktop workload (Visual Studio) installed.
- Android: Ensure an emulator or device is connected via `adb`.

## Upgrading Dependencies

Run:

```bash
flutter pub upgrade --major-versions
```

Resolve any breaking changes and re-run `flutter analyze`.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
