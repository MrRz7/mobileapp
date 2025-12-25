import '../../domain/entities/progress_record.dart';

/// Data Transfer Object for ProgressRecord entity
class ProgressRecordDto {
  final String id;
  final String userId;
  final String timestamp;
  final double? weightKg;
  final String? completedWorkoutId;
  final Map<String, dynamic>? additionalData;
  
  ProgressRecordDto({
    required this.id,
    required this.userId,
    required this.timestamp,
    this.weightKg,
    this.completedWorkoutId,
    this.additionalData,
  });
  
  factory ProgressRecordDto.fromJson(Map<String, dynamic> json) {
    return ProgressRecordDto(
      id: json['id'] as String,
      userId: json['userId'] as String,
      timestamp: json['timestamp'] as String,
      weightKg: (json['weightKg'] as num?)?.toDouble(),
      completedWorkoutId: json['completedWorkoutId'] as String?,
      additionalData: json['additionalData'] != null
          ? Map<String, dynamic>.from(json['additionalData'] as Map)
          : null,
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'timestamp': timestamp,
      'weightKg': weightKg,
      'completedWorkoutId': completedWorkoutId,
      'additionalData': additionalData,
    };
  }
  
  ProgressRecord toEntity() {
    return ProgressRecord(
      id: id,
      userId: userId,
      timestamp: DateTime.parse(timestamp),
      weightKg: weightKg,
      completedWorkoutId: completedWorkoutId,
      additionalData: additionalData,
    );
  }
  
  static ProgressRecordDto fromEntity(ProgressRecord record) {
    return ProgressRecordDto(
      id: record.id,
      userId: record.userId,
      timestamp: record.timestamp.toIso8601String(),
      weightKg: record.weightKg,
      completedWorkoutId: record.completedWorkoutId,
      additionalData: record.additionalData,
    );
  }
}
