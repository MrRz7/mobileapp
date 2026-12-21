/// Workout completion percentages and streaks for Dart and Flutter apps.
library;

/// The share of [scheduled] workouts [completed], as a percentage from 0 to 100.
///
/// Returns zero for a nonpositive schedule or completion count. Extra workouts
/// never raise the score above 100. Use the unrounded result for calculations
/// and round it only for display.
double workoutCompletionPercent({
  required int completed,
  required int scheduled,
}) {
  if (scheduled <= 0 || completed <= 0) return 0.0;
  if (completed >= scheduled) return 100.0;
  return (completed / scheduled) * 100;
}

/// Returns the streak in calendar days after logging [workout].
///
/// Supply [lastWorkout] and [currentStreak] from the previous log entry.
/// The first workout starts a streak of one. Multiple sessions on one date
/// count once. Consecutive dates extend the streak, even across a clock
/// change. A gap or an earlier date starts a new streak.
///
/// Dates are read in the time zone of each input. Convert both timestamps
/// to the same calendar (for example, both local) before calling. For a
/// backfilled history, replay workouts in chronological order.
int nextWorkoutStreak({
  required DateTime workout,
  required DateTime? lastWorkout,
  required int currentStreak,
}) {
  if (lastWorkout == null || currentStreak < 1) return 1;

  // Project the date fields onto UTC so a local 23-hour day still counts.
  final gap = _calendarDate(workout).difference(_calendarDate(lastWorkout));
  return switch (gap.inDays) {
    0 => currentStreak,
    1 => currentStreak + 1,
    _ => 1,
  };
}

DateTime _calendarDate(DateTime timestamp) =>
    DateTime.utc(timestamp.year, timestamp.month, timestamp.day);
