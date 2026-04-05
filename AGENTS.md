# Repository Guidelines

## Project Structure & Module Organization
This repository is a Flutter application. Put app code in `lib/`, starting from `lib/main.dart`. Keep widget and logic files grouped by feature as the codebase grows, and mirror that structure under `test/`. Platform runners and generated integration points live in `android/`, `ios/`, `macos/`, `linux/`, `windows/`, and `web/`; treat those as platform configuration unless a task explicitly requires native changes. Project-wide analyzer rules are defined in `analysis_options.yaml`, and dependencies live in `pubspec.yaml`.

## Build, Test, and Development Commands
Run `flutter pub get` after changing dependencies. Use `flutter run` to launch the app locally on the selected device or emulator. Use `flutter analyze` to run static analysis with the configured `flutter_lints` rules. Use `flutter test` to run the widget test suite in `test/`. For release artifacts, use platform-specific commands such as `flutter build apk` or `flutter build web`.

## Coding Style & Naming Conventions
Follow standard Dart and Flutter style: 2-space indentation, trailing commas where they improve formatting, and one widget per responsibility. Format code with `dart format .` before submitting changes. Use `UpperCamelCase` for classes and widgets, `lowerCamelCase` for methods and variables, and `snake_case.dart` for file names. Avoid editing generated files under Flutter platform output directories unless the change is intentional and reproducible.

## Testing Guidelines
Use `flutter_test` for unit and widget coverage. Place tests in `test/` and name files with the `_test.dart` suffix, for example `login_form_test.dart`. Prefer focused widget tests over broad smoke tests, and cover new UI states or regressions introduced by a change. Run `flutter test` locally before opening a PR; run `flutter analyze` alongside it.

## Commit & Pull Request Guidelines
Git history is not available in this workspace, so use a conservative convention: short, imperative commit subjects such as `feat: add login screen` or `fix: correct counter state`. Keep commits scoped to one change. PRs should include a clear summary, testing notes, linked issue or task IDs when available, and screenshots or recordings for visible UI changes.

## Configuration Notes
Keep secrets and environment-specific values out of source files. Declare Flutter assets and fonts in `pubspec.yaml`, and document any new setup steps in `README.md` when local development requirements change.
