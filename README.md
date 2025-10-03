## Rush

Rush is a Flutter application targeting mobile, web, and desktop. It uses Material 3, custom fonts, and a named-route navigation structure with a modular screens layout.

### Overview

- **Framework**: Flutter (Dart)
- **Design system**: Material 3 with a seed color theme
- **Navigation**: `MaterialApp` with named routes (`/home`, `/explore`, `/orders`, `/profile`)
- **State management**: Built-in `setState` in StatefulWidgets; no Provider/Riverpod used yet
- **Assets**: Images, icons, and multiple custom font families declared in `pubspec.yaml`

### App entrypoint

`lib/main.dart` initializes `MaterialApp` with `LandingScreen` as the home and registers routes for core sections: Home, Explore, Orders, and Profile. The app hides the debug banner and applies a color scheme generated from a seed color.

### Notable screens

- `lib/screens/wallet/top_up_amount_screen.dart`: A focused UI for entering a currency amount with validation and formatting:
  - Clears the default `0` placeholder on focus
  - Restricts input to numeric with up to two decimals
  - Centers input with a currency prefix (₺)
  - Enables the "Top Up" action only when the value is non-empty and not `0`, then returns to the previous screen

### Project structure (high level)

- `lib/`
  - `screens/` — Feature screens (e.g., `home`, `explore`, `orders`, `profile`, `wallet`)
  - `main.dart` — App bootstrap, theming, and route table
- `assets/`
  - `images/`, `icons/`, `fonts/` — Declared in `pubspec.yaml`

### Theming

Material 3 is enabled via `ThemeData(useMaterial3: true)` and a `ColorScheme` generated from a seed color (`0xFFE62323`). Custom fonts (e.g., SF Pro Display, Actor, Aguafina Script) are included and can be referenced by their family names.

### State management

The current codebase uses local `StatefulWidget` + `setState` for view state. There are no Provider or Riverpod dependencies configured. Introduce a state library later if shared/async state grows.

### Requirements

- Flutter SDK (see `.metadata` and your local toolchain)
- Dart SDK compatible with `environment: sdk: ^3.7.2`

### Setup

1. Install Flutter and set up platforms (iOS/Android/Web/Desktop) as needed
2. Fetch dependencies:
   - `flutter pub get`
3. Run the app:
   - Mobile: `flutter run` (choose device)
   - Web: `flutter run -d chrome`

### Build

- Android: `flutter build apk` or `flutter build appbundle`
- iOS: `flutter build ios`
- Web: `flutter build web`
- macOS/Windows/Linux: corresponding `flutter build <platform>` if enabled

### Testing & linting

- Tests: `flutter test`
- Lints: uses `flutter_lints`; configure in `analysis_options.yaml`

### Assets & fonts

Assets and fonts are declared under `flutter:` in `pubspec.yaml`. Ensure files exist under `assets/images/`, `assets/icons/`, and `assets/fonts/`. Reference fonts by `family` in `TextStyle`.

### Notes

- Rename package metadata in `pubspec.yaml` (`name`, `description`) as needed
- Add additional routes/screens by updating `MaterialApp.routes` in `lib/main.dart`
