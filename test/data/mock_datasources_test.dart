import 'package:adaptive_fitness_coach/features/progress/data/datasources/mock_progress_datasource.dart';
import 'package:adaptive_fitness_coach/features/progress/domain/entities/progress_record.dart';
import 'package:adaptive_fitness_coach/features/training/data/datasources/mock_workout_datasource.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
    'sample plans include only sessions and edits stay with one user',
    () async {
      final source = MockWorkoutDataSourceImpl();
      final sessions = await source.getWorkoutPlan('one');

      expect(sessions, hasLength(4));
      expect(sessions.every((session) => session.exercises.isNotEmpty), isTrue);
      final custom = [sessions.last];
      await source.saveWorkoutPlan('one', custom);
      custom.clear();

      expect(await source.getWorkoutPlan('one'), [sessions.last]);
      expect(await source.getWorkoutPlan('two'), sessions);
    },
  );

  test(
    'progress uses separate weight and workout records for each user',
    () async {
      final source = MockProgressDataSourceImpl();
      final history = await source.getProgressRecords('one');

      expect(history.every((record) => record.userId == 'one'), isTrue);
      expect(history.any((record) => record.isWeightLog), isTrue);
      expect(history.any((record) => record.isWorkoutCompletion), isTrue);

      final record = ProgressRecord(
        id: 'extra',
        userId: 'one',
        timestamp: DateTime.now(),
        completedWorkoutId: 'session',
      );
      await source.addProgressRecord('one', record);
      expect(await source.getProgressRecords('one'), [...history, record]);
      await expectLater(
        source.addProgressRecord('two', record),
        throwsArgumentError,
      );
      expect(await source.getProgressRecords('two'), isNot(contains(record)));
    },
  );
}
