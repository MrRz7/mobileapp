# workout_consistency

Calculate completion percentages and daily streaks in a Dart or Flutter app.
The two functions take values from your own workout log. They read no system
clock, store no history, and have no runtime dependencies.

## Install

Install [workout_consistency from pub.dev](https://pub.dev/packages/workout_consistency)
in a Dart 3 or Flutter project.

```sh
dart pub add workout_consistency
```

### Development version

To use the source from GitHub, add this entry to your app's `pubspec.yaml`
and run `dart pub get` or `flutter pub get`.

```yaml
dependencies:
  workout_consistency:
    git:
      url: https://github.com/MrRz7/mobileapp.git
      path: packages/workout_consistency
```

## Count sessions and days

Three sessions toward a goal of four give a completion score of 75%. Two
sessions on one day still count as one day toward the streak.

```dart
import 'package:workout_consistency/workout_consistency.dart';

void main() {
  final sessions = [
    DateTime.utc(2026, 1, 31, 18),
    DateTime.utc(2026, 2, 1, 9),
    DateTime.utc(2026, 2, 1, 17),
  ];

  DateTime? previous;
  var streak = 0;
  for (final session in sessions) {
    streak = nextWorkoutStreak(
      workout: session,
      lastWorkout: previous,
      currentStreak: streak,
    );
    previous = session;
  }

  final percent = workoutCompletionPercent(
    completed: sessions.length,
    scheduled: 4,
  );

  print('${percent.toStringAsFixed(1)}% complete'); // 75.0% complete
  print('$streak consecutive days'); // 2 consecutive days
}
```

- `workoutCompletionPercent` returns a `double` between 0 and 100. Extra sessions
  count up to 100%. If either count is zero or negative, the result is zero.
- `nextWorkoutStreak` returns the number of consecutive calendar days ending on
  the logged workout. A first session starts at one. A session on the same
  date leaves the count unchanged. A gap or a date before the last log starts
  a new streak.

Choose one time zone for both timestamps. The function compares their year,
month and day fields, so a workout just after midnight can extend a streak
even if the previous session ended only minutes earlier. Save the returned
count and workout timestamp together. Replay historical logs in date order.

## Run locally

From the package directory, run the example and the tests.

```sh
dart pub get
dart run example/main.dart
dart analyze
dart test
```

Extracted from [Adaptive Fitness Coach](https://github.com/MrRz7/mobileapp).
Released under the [MIT License](LICENSE).
