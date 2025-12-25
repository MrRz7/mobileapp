import '../../domain/entities/workout_session.dart';
import '../../../../core/entities/enums.dart';

abstract class MockWorkoutDataSource {
  Future<List<WorkoutSession>> getWorkoutPlan(String userId);
  Future<void> saveWorkoutPlan(String userId, List<WorkoutSession> sessions);
}

class MockWorkoutDataSourceImpl implements MockWorkoutDataSource {
  final Map<String, List<WorkoutSession>> _workoutPlans = {};
  
  @override
  Future<List<WorkoutSession>> getWorkoutPlan(String userId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _workoutPlans[userId] ?? _generateDefaultPlan();
  }
  
  @override
  Future<void> saveWorkoutPlan(String userId, List<WorkoutSession> sessions) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _workoutPlans[userId] = sessions;
  }
  
  List<WorkoutSession> _generateDefaultPlan() {
    return [
      WorkoutSession(
        id: '1',
        name: 'Upper Body Strength',
        type: WorkoutType.strength,
        dayOfWeek: 1,
        durationMinutes: 45,
        exercises: ['Bench Press', 'Rows', 'Shoulder Press', 'Bicep Curls', 'Tricep Dips'],
        isCompleted: false,
      ),
      WorkoutSession(
        id: '2',
        name: 'Cardio & Core',
        type: WorkoutType.cardio,
        dayOfWeek: 2,
        durationMinutes: 30,
        exercises: ['Running', 'Planks', 'Mountain Climbers', 'Burpees'],
        isCompleted: false,
      ),
      WorkoutSession(
        id: '3',
        name: 'Lower Body Power',
        type: WorkoutType.strength,
        dayOfWeek: 3,
        durationMinutes: 50,
        exercises: ['Squats', 'Deadlifts', 'Lunges', 'Leg Press', 'Calf Raises'],
        isCompleted: false,
      ),
      WorkoutSession(
        id: '4',
        name: 'Active Recovery',
        type: WorkoutType.flexibility,
        dayOfWeek: 4,
        durationMinutes: 30,
        exercises: ['Yoga Flow', 'Stretching', 'Foam Rolling'],
        isCompleted: false,
      ),
      WorkoutSession(
        id: '5',
        name: 'Full Body HIIT',
        type: WorkoutType.hiit,
        dayOfWeek: 5,
        durationMinutes: 35,
        exercises: ['Jump Squats', 'Push-ups', 'Kettlebell Swings', 'Box Jumps'],
        isCompleted: false,
      ),
    ];
  }
}
