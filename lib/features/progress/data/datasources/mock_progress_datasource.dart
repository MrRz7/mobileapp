import '../../../../core/entities/date_range.dart';
import '../../domain/entities/progress_record.dart';
import '../repositories/mock_progress_repository.dart';

abstract class MockProgressDataSource {
  Future<List<ProgressRecord>> getProgressRecords(String userId);
  Future<void> addProgressRecord(String userId, ProgressRecord record);
}

class MockProgressDataSourceImpl implements MockProgressDataSource {
  final _samples = MockProgressRepository();
  final Map<String, List<ProgressRecord>> _progressRecords = {};

  @override
  Future<List<ProgressRecord>> getProgressRecords(String userId) async {
    final saved = _progressRecords[userId];
    if (saved != null) return List.of(saved);

    // The demo history starts 30 days ago and includes today.
    final result = await _samples.getRecords(userId, DateRange.lastDays(31));
    final records = result.fold(
      (failure) => throw StateError(failure.message),
      (records) => records,
    );
    return List.of(_progressRecords[userId] ??= records);
  }

  @override
  Future<void> addProgressRecord(String userId, ProgressRecord record) async {
    if (record.userId != userId) {
      throw ArgumentError.value(
        record.userId,
        'record.userId',
        'Mismatched user',
      );
    }
    (_progressRecords[userId] ??= []).add(record);
  }
}
