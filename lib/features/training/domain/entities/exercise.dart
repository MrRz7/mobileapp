import 'package:equatable/equatable.dart';

/// An individual exercise within a workout session
class Exercise extends Equatable {
  final String name;
  final int sets;
  final int reps;
  final int? durationSeconds;
  
  const Exercise({
    required this.name,
    required this.sets,
    required this.reps,
    this.durationSeconds,
  });
  
  Exercise copyWith({
    String? name,
    int? sets,
    int? reps,
    int? durationSeconds,
  }) {
    return Exercise(
      name: name ?? this.name,
      sets: sets ?? this.sets,
      reps: reps ?? this.reps,
      durationSeconds: durationSeconds ?? this.durationSeconds,
    );
  }
  
  @override
  List<Object?> get props => [name, sets, reps, durationSeconds];
}
