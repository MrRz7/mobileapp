import '../../domain/entities/workout_session.dart';
import '../repositories/mock_workout_plan_repository.dart';

abstract class MockWorkoutDataSource {
  Future<List<WorkoutSession>> getWorkoutPlan(String userId);
  Future<void> saveWorkoutPlan(String userId, List<WorkoutSession> sessions);
}

class MockWorkoutDataSourceImpl implements MockWorkoutDataSource {
  final _samples = MockWorkoutPlanRepository();
  final Map<String, List<WorkoutSession>> _workoutPlans = {};

  @override
  Future<List<WorkoutSession>> getWorkoutPlan(String userId) async {
    final saved = _workoutPlans[userId];
    if (saved != null) return List.of(saved);

    // Use the same schedule as the demo repository, omitting rest days.
    final result = await _samples.getCurrentPlan(userId);
    return result.fold(
      (failure) => throw StateError(failure.message),
      (plan) =>
          plan?.weeklySchedule
              .map((day) => day.session)
              .whereType<WorkoutSession>()
              .toList() ??
          <WorkoutSession>[],
    );
  }

  @override
  Future<void> saveWorkoutPlan(
    String userId,
    List<WorkoutSession> sessions,
  ) async {
    _workoutPlans[userId] = List.of(sessions);
  }
}
