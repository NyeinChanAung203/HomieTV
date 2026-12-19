# Repository Guidelines

## Project Structure

- `lib/main.dart` is the Flutter entry point and currently contains the starter app and its widgets. Put new Dart source under `lib/` and group related files as features grow.
- `test/` holds Flutter tests, including the counter smoke test in `test/widget_test.dart`.
- `android/` and `ios/` contain the native runners. Platform icons and launch resources live in `android/app/src/main/res/` and `ios/Runner/Assets.xcassets/`. Declare any new bundled Flutter assets in `pubspec.yaml`.
- `API.md` documents HomieTV endpoints and example responses. Check it when adding or updating API integrations.

## Build, Test, and Development

Use a Flutter SDK that includes Dart 3.12 or another version allowed by `pubspec.yaml`. Run these commands from the repository root.

- `flutter pub get` installs dependencies.
- `flutter run` starts the app on a connected device, emulator, or simulator. Use `flutter devices` to list targets and `flutter run -d <device-id>` to select one.
- `flutter analyze` runs static analysis, and `flutter test` runs the Flutter test suite.
- `flutter build apk` builds an Android APK. On macOS with Xcode configured, `flutter build ios --simulator` builds for the iOS simulator.

## Coding Style and Naming

Use two-space indentation and run `dart format lib test` before submitting Dart changes. Use `snake_case.dart` for filenames, `UpperCamelCase` for types, and `lowerCamelCase` for functions and variables. Follow `analysis_options.yaml`, which enables Flutter lints and prefers single quotes and `const` constructors. Avoid `print` calls in application code.

## Testing

Use `flutter_test` and name files `*_test.dart`. Use descriptive test names and `testWidgets` with `WidgetTester` for UI behavior. Run a focused test with `flutter test test/widget_test.dart`. Cover behavior changes and bug fixes with focused tests. No coverage threshold is documented.

## Commits and Pull Requests

Git history was unavailable in this checkout. Use short, imperative commit subjects. In each pull request, summarize the change, list verification commands and results, link related issues when available, and include screenshots or a recording for visible UI changes.

## Warning

Do not write testcases for now.