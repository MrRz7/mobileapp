import '../../../../core/entities/enums.dart';
import '../../domain/entities/workout_plan.dart';
import '../../domain/entities/workout_day.dart';
import '../../domain/entities/workout_session.dart';
import '../../domain/entities/exercise.dart';

/// Data Transfer Object for WorkoutPlan entity
class WorkoutPlanDto {
  final String id;
  final String userId;
  final List<Map<String, dynamic>> weeklySchedule;
  final String generatedAt;
  final String? expiresAt;
  
  WorkoutPlanDto({
    required this.id,
    required this.userId,
    required this.weeklySchedule,
    required this.generatedAt,
    this.expiresAt,
  });
  
  factory WorkoutPlanDto.fromJson(Map<String, dynamic> json) {
    return WorkoutPlanDto(
      id: json['id'] as String,
      userId: json['userId'] as String,
      weeklySchedule: (json['weeklySchedule'] as List)
          .map((e) => Map<String, dynamic>.from(e as Map))
          .toList(),
      generatedAt: json['generatedAt'] as String,
      expiresAt: json['expiresAt'] as String?,
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'weeklySchedule': weeklySchedule,
      'generatedAt': generatedAt,
      'expiresAt': expiresAt,
    };
  }
  
  WorkoutPlan toEntity() {
    return WorkoutPlan(
      id: id,
      userId: userId,
      weeklySchedule: weeklySchedule.map(_parseWorkoutDay).toList(),
      generatedAt: DateTime.parse(generatedAt),
      expiresAt: expiresAt != null ? DateTime.parse(expiresAt!) : null,
    );
  }
  
  static WorkoutPlanDto fromEntity(WorkoutPlan plan) {
    return WorkoutPlanDto(
      id: plan.id,
      userId: plan.userId,
      weeklySchedule: plan.weeklySchedule.map(_serializeWorkoutDay).toList(),
      generatedAt: plan.generatedAt.toIso8601String(),
      expiresAt: plan.expiresAt?.toIso8601String(),
    );
  }
  
  static WorkoutDay _parseWorkoutDay(Map<String, dynamic> json) {
    final day = DayOfWeek.values.firstWhere(
      (e) => e.name == json['day'],
    );
    final isRestDay = json['isRestDay'] as bool;
    
    if (isRestDay) {
      return WorkoutDay.restDay(day);
    }
    
    final sessionJson = json['session'] as Map<String, dynamic>;
    final session = WorkoutSession(
      type: WorkoutType.values.firstWhere(
        (e) => e.name == sessionJson['type'],
      ),
      durationMinutes: sessionJson['durationMinutes'] as int,
      exercises: (sessionJson['exercises'] as List)
          .map((e) => Exercise(
                name: e['name'] as String,
                sets: e['sets'] as int,
                reps: e['reps'] as int,
                durationSeconds: e['durationSeconds'] as int?,
              ))
          .toList(),
    );
    
    return WorkoutDay.workoutDay(day, session);
  }
  
  static Map<String, dynamic> _serializeWorkoutDay(WorkoutDay day) {
    final json = <String, dynamic>{
      'day': day.day.name,
      'isRestDay': day.isRestDay,
    };
    
    if (!day.isRestDay && day.session != null) {
      json['session'] = {
        'type': day.session!.type.name,
        'durationMinutes': day.session!.durationMinutes,
        'exercises': day.session!.exercises
            .map((e) => {
                  'name': e.name,
                  'sets': e.sets,
                  'reps': e.reps,
                  'durationSeconds': e.durationSeconds,
                })
            .toList(),
      };
    }
    
    return json;
  }
}
