# Contributing to FitCoach

A useful first contribution can be a reproducible bug report, a test for a missing case, or a focused improvement to the demo. Check [existing issues](https://github.com/MrRz7/mobileapp/issues) first.

[Good first issues](https://github.com/MrRz7/mobileapp/issues?q=is%3Aissue+is%3Aopen+label%3A%22good+first+issue%22) have a small scope and a starting point in the code. [Help wanted](https://github.com/MrRz7/mobileapp/issues?q=is%3Aissue+is%3Aopen+label%3A%22help+wanted%22) includes larger features and design questions. If someone has already started a change, discuss how you can help in the issue.

For a bug, include the Flutter version, platform, steps, expected result and actual result. Reproduce with the local demo and remove personal details from screenshots. Keep credentials, real health records and private project settings out of issues, patches and logs.

## Check the Flutter app

Use the Flutter version in [the checks workflow](.github/workflows/checks.yml). Run these commands at the repository root with no Supabase settings.

```sh
flutter pub get
flutter analyze --no-fatal-infos
flutter test
flutter build web --release
```

The checks fail on analyzer errors and warnings. The original project still has informational lint and deprecation notices. Keep formatting changes focused on the files you edit.

If the Flutter icon optimizer on Windows cannot write to a non-ASCII path, use `flutter build web --release --no-tree-shake-icons` or build in an ASCII-only directory. The Dart publish dry run also works from an ASCII-only checkout.

To refresh the README images after changing those screens, run `flutter test tool/screenshots_test.dart` and inspect the images under `docs/screenshots`. The renderer uses the app’s widgets, bundled fonts and a sample profile.

## Check the standalone package

Run these commands from [packages/workout_consistency](packages/workout_consistency).

```sh
dart pub get
dart analyze
dart test
dart run example/main.dart
dart pub publish --dry-run
```

The final command validates the package without uploading it. Keep the library independent of Flutter. Cover date boundaries and repeated sessions with tests when changing streak calculations.

## Submit a change

Fork the repository, work on a branch and open a pull request against `main`. Describe the problem, the solution and the checks you ran. Include a screenshot for visible changes and a regression test for a bug when possible. Only contribute code and assets you have permission to share under the project's license.
