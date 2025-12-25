import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/entities/date_range.dart';
import '../../domain/entities/progress_record.dart';
import '../models/progress_record_dto.dart';

abstract class FirebaseProgressDataSource {
  Future<ProgressRecord> saveRecord(ProgressRecord record);
  Future<List<ProgressRecord>> getRecords(String userId, DateRange range);
  Future<ProgressRecord?> getLatestWeight(String userId);
  Future<int> getCompletedWorkoutsCount(String userId, DateRange range);
  Future<int> getConsecutiveMissedWorkouts(String userId);
}

class FirebaseProgressDataSourceImpl implements FirebaseProgressDataSource {
  final FirebaseFirestore _firestore;
  
  FirebaseProgressDataSourceImpl(this._firestore);
  
  CollectionReference<Map<String, dynamic>> get _recordsCollection =>
      _firestore.collection('progressRecords');
  
  @override
  Future<ProgressRecord> saveRecord(ProgressRecord record) async {
    try {
      final dto = ProgressRecordDto.fromEntity(record);
      await _recordsCollection.doc(record.id).set(dto.toJson());
      return record;
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
  
  @override
  Future<List<ProgressRecord>> getRecords(String userId, DateRange range) async {
    try {
      final query = await _recordsCollection
          .where('userId', isEqualTo: userId)
          .where('timestamp', isGreaterThanOrEqualTo: range.start.toIso8601String())
          .where('timestamp', isLessThanOrEqualTo: range.end.toIso8601String())
          .orderBy('timestamp', descending: true)
          .get();
      
      return query.docs.map((doc) {
        final data = doc.data();
        data['id'] = doc.id;
        return ProgressRecordDto.fromJson(data).toEntity();
      }).toList();
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
  
  @override
  Future<ProgressRecord?> getLatestWeight(String userId) async {
    try {
      final query = await _recordsCollection
          .where('userId', isEqualTo: userId)
          .where('weightKg', isNull: false)
          .orderBy('timestamp', descending: true)
          .limit(1)
          .get();
      
      if (query.docs.isEmpty) return null;
      
      final data = query.docs.first.data();
      data['id'] = query.docs.first.id;
      return ProgressRecordDto.fromJson(data).toEntity();
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
  
  @override
  Future<int> getCompletedWorkoutsCount(String userId, DateRange range) async {
    try {
      final query = await _recordsCollection
          .where('userId', isEqualTo: userId)
          .where('timestamp', isGreaterThanOrEqualTo: range.start.toIso8601String())
          .where('timestamp', isLessThanOrEqualTo: range.end.toIso8601String())
          .get();
      
      return query.docs
          .where((doc) => doc.data()['completedWorkoutId'] != null)
          .length;
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
  
  @override
  Future<int> getConsecutiveMissedWorkouts(String userId) async {
    // This would require more complex logic with scheduled workouts
    // For now, return 0 as a placeholder
    return 0;
  }
}
