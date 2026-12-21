# FitCoach · Adaptive Fitness Coach

A Flutter app for exploring a week of workouts, building meals and tracking progress. I built FitCoach independently in my second year of university, with coding assistance from Claude. I’m sharing the app and its [workout tracking package](packages/workout_consistency) so other developers can run the demo, study the code and reuse the calculations.

[![Flutter and Dart checks](https://github.com/MrRz7/mobileapp/actions/workflows/checks.yml/badge.svg?branch=main)](https://github.com/MrRz7/mobileapp/actions/workflows/checks.yml)
[![workout_consistency on pub.dev](https://img.shields.io/pub/v/workout_consistency.svg?label=workout_consistency)](https://pub.dev/packages/workout_consistency)
[![License — MIT](https://img.shields.io/badge/license-MIT-317A52)](LICENSE)

<p align="center">
  <img src="docs/screenshots/sign-in.png" width="31%" alt="FitCoach sign-in with the local demo button">
  <img src="docs/screenshots/onboarding.png" width="31%" alt="Profile setup with sample measurements">
  <img src="docs/screenshots/progress.png" width="31%" alt="Progress view with a weight history chart and activity totals">
</p>

## Try it in Chrome

Install the [Flutter SDK](https://docs.flutter.dev/get-started/install) and Chrome. The checks use Flutter 3.50.3. Keep the whole repository together because the app imports a local Dart package.

```sh
git clone https://github.com/MrRz7/mobileapp.git
cd mobileapp
flutter pub get
flutter run -d chrome
```

Select **Try the demo** to explore a sample profile without creating an account. To try the onboarding flow, sign in with the local test account `demo@fitness.com` and password `demo123`. Use sample data only.

| Screen | What to try |
| --- | --- |
| Profile | Review sample measurements and activity totals. Change the theme in Settings. |
| Training | Pick a day, mark exercises complete, then finish the workout. |
| Diet | Search the food list, combine ingredients into a meal and inspect the nutrition totals. |
| Progress | Check the chart, streak and weekly activity after logging a workout. |

The repository also contains Android and iOS projects. Use `flutter devices` and `flutter run -d <device-id>` with a configured device. The Android release configuration uses a development signing key. Configure your own signing before distributing a build.

## How the demo stores data

The default build uses mock authentication and in-memory fitness data. Restarting clears changes. Custom meals are shared between demo profiles in the same session. The theme preference persists on the device. Some exercise and meal images and links use external sites.

This is an educational prototype. Use fictional details and a disposable password. The calculators provide example estimates. Subscription and administrative screens simulate features and do not process payments.

### Optional Supabase Auth

The local demo needs no backend. To experiment with email authentication, use a new development project, review the [example schema](supabase_schema.sql) and apply it once in that project. Check your database access policies before connecting a client.

```sh
flutter run -d chrome --dart-define=SUPABASE_URL=https://YOUR_PROJECT.supabase.co --dart-define=SUPABASE_PUBLISHABLE_KEY=YOUR_PUBLISHABLE_KEY
```

Provide both values together. [Supabase publishable keys](https://supabase.com/docs/guides/getting-started/api-keys) are visible in client builds. Never pass a secret or service-role key. This mode replaces the demo login and uses the profile table for account metadata. Workouts, nutrition and progress still use local demo storage. The original Firestore adapters are not registered.

## Use the Dart package

[`workout_consistency` on pub.dev](https://pub.dev/packages/workout_consistency) calculates workout completion and consecutive training days without Flutter or a database. The app uses the [local source](packages/workout_consistency) for the same calculations. To use the library in your own Dart or Flutter project, run the following command.

```sh
dart pub add workout_consistency
```

```dart
import 'package:workout_consistency/workout_consistency.dart';

void main() {
  final percent = workoutCompletionPercent(completed: 3, scheduled: 4);
  print(percent); // 75.0
}
```

The [runnable example](packages/workout_consistency/example/main.dart) shows how to count multiple workouts on one day. See the [API reference](https://pub.dev/documentation/workout_consistency/latest/) for details.

## Get involved

For a first contribution, try [handling an empty weight history](https://github.com/MrRz7/mobileapp/issues/2). If you enjoy working with charts, help [connect the period selector to the progress data](https://github.com/MrRz7/mobileapp/issues/3). Both tasks use fictional data and run without a backend.

You can also [report a bug or suggest a feature](https://github.com/MrRz7/mobileapp/issues/new/choose). Please use the sample profile and keep personal information out of reports.

## Development

- [App startup and service registration](lib/injection_container.dart) select the authentication provider and create the BLoCs and Cubits.
- [Features](lib/features) contain presentation, domain and data code. [Shared data](lib/core/data) contains the demo profiles, workout history and food catalog.
- [Contributing](CONTRIBUTING.md) covers app tests, screenshot generation and package checks.
- [Course notes](DOCUMENTATION.md) and the [presentation guide](TEAM_DOCUMENTATION.md) preserve the original university work. Some design ideas and setup steps in those notes have since changed.

## License

The original source and documentation are available under the [MIT License](LICENSE). [Poppins](https://github.com/google/fonts/tree/main/ofl/poppins) is bundled under the [SIL Open Font License](assets/fonts/poppins/OFL.txt). Dependencies, platform assets and externally hosted media retain their respective licenses.
