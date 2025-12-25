import '../../domain/entities/progress_record.dart';

abstract class MockProgressDataSource {
  Future<List<ProgressRecord>> getProgressRecords(String userId);
  Future<void> addProgressRecord(String userId, ProgressRecord record);
}

class MockProgressDataSourceImpl implements MockProgressDataSource {
  final Map<String, List<ProgressRecord>> _progressRecords = {};
  
  @override
  Future<List<ProgressRecord>> getProgressRecords(String userId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _progressRecords[userId] ?? _generateSampleProgress();
  }
  
  @override
  Future<void> addProgressRecord(String userId, ProgressRecord record) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _progressRecords[userId] ??= [];
    _progressRecords[userId]!.add(record);
  }
  
  List<ProgressRecord> _generateSampleProgress() {
    final now = DateTime.now();
    return [
      ProgressRecord(
        id: '1',
        timestamp: now.subtract(const Duration(days: 30)),
        weight: 82.0,
        workoutsCompleted: 4,
        caloriesConsumed: 2100,
      ),
      ProgressRecord(
        id: '2',
        timestamp: now.subtract(const Duration(days: 23)),
        weight: 81.5,
        workoutsCompleted: 5,
        caloriesConsumed: 2050,
      ),
      ProgressRecord(
        id: '3',
        timestamp: now.subtract(const Duration(days: 16)),
        weight: 80.8,
        workoutsCompleted: 4,
        caloriesConsumed: 2000,
      ),
      ProgressRecord(
        id: '4',
        timestamp: now.subtract(const Duration(days: 9)),
        weight: 80.2,
        workoutsCompleted: 5,
        caloriesConsumed: 1980,
      ),
      ProgressRecord(
        id: '5',
        timestamp: now.subtract(const Duration(days: 2)),
        weight: 79.5,
        workoutsCompleted: 5,
        caloriesConsumed: 1950,
      ),
    ];
  }
}
