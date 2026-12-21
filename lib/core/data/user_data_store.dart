import 'package:workout_consistency/workout_consistency.dart';

import '../../features/progress/domain/progress_analytics.dart';

import '../entities/enums.dart';
import '../entities/user_role.dart';

/// Centralized store for all user-specific data
/// This simulates a database with realistic data for each user
class UserDataStore {
  static final Map<String, UserProfileData> _userProfiles = {
    'admin@fitness.com': UserProfileData(
      email: 'admin@fitness.com',
      displayName: 'Alex Johnson',
      role: UserRole.admin,
      photoUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200',
      age: 32,
      gender: Gender.male,
      weight: 82.5,
      height: 180,
      fitnessGoal: FitnessGoal.maintain,
      activityLevel: ActivityLevel.active,
      workoutsCompleted: 156,
      totalCaloriesBurned: 89500,
      currentStreak: 24,
      memberSince: DateTime(2023, 1, 15),
      bmi: 25.5,
      bmr: 1876,
      tdee: 2890,
      dailyCalorieTarget: 2800,
      weightHistory: [83.0, 82.8, 82.5, 82.3, 82.5],
    ),
    'premium@fitness.com': UserProfileData(
      email: 'premium@fitness.com',
      displayName: 'Sarah Miller',
      role: UserRole.premium,
      photoUrl: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=200',
      age: 28,
      gender: Gender.female,
      weight: 62.0,
      height: 165,
      fitnessGoal: FitnessGoal.loseWeight,
      activityLevel: ActivityLevel.moderate,
      workoutsCompleted: 48,
      totalCaloriesBurned: 24600,
      currentStreak: 12,
      memberSince: DateTime(2024, 6, 1),
      bmi: 22.8,
      bmr: 1412,
      tdee: 2188,
      dailyCalorieTarget: 1800,
      weightHistory: [65.0, 64.2, 63.5, 62.8, 62.0],
    ),
    'demo@fitness.com': UserProfileData(
      email: 'demo@fitness.com',
      displayName: 'Mike Chen',
      role: UserRole.free,
      photoUrl: null,
      age: 25,
      gender: Gender.male,
      weight: 75.0,
      height: 175,
      fitnessGoal: FitnessGoal.gainMuscle,
      activityLevel: ActivityLevel.light,
      workoutsCompleted: 8,
      totalCaloriesBurned: 3200,
      currentStreak: 3,
      memberSince: DateTime(2024, 11, 15),
      bmi: 24.5,
      bmr: 1756,
      tdee: 2415,
      dailyCalorieTarget: 2600,
      weightHistory: [74.0, 74.5, 74.8, 75.0, 75.0],
    ),
    'test@test.com': UserProfileData(
      email: 'test@test.com',
      displayName: 'Test User',
      role: UserRole.free,
      photoUrl: null,
      age: 30,
      gender: Gender.male,
      weight: 80.0,
      height: 178,
      fitnessGoal: FitnessGoal.maintain,
      activityLevel: ActivityLevel.sedentary,
      workoutsCompleted: 2,
      totalCaloriesBurned: 800,
      currentStreak: 1,
      memberSince: DateTime(2024, 12, 1),
      bmi: 25.2,
      bmr: 1820,
      tdee: 2184,
      dailyCalorieTarget: 2200,
      weightHistory: [80.0, 80.0, 80.0, 80.0, 80.0],
    ),
  };

  static final Map<String, UserProgressData> _userProgress = {
    'admin@fitness.com': UserProgressData(
      workoutsThisWeek: 5,
      workoutsThisMonth: 18,
      caloriesBurnedThisWeek: 3200,
      caloriesBurnedThisMonth: 12800,
      consistencyPercent: 92,
      weeklyWorkoutDays: [true, true, true, false, true, true, false],
      recentWeights: [83.0, 82.8, 82.5, 82.3, 82.5],
      weightChange: -0.5,
    ),
    'premium@fitness.com': UserProgressData(
      workoutsThisWeek: 4,
      workoutsThisMonth: 14,
      caloriesBurnedThisWeek: 2100,
      caloriesBurnedThisMonth: 8400,
      consistencyPercent: 85,
      weeklyWorkoutDays: [true, true, false, true, true, false, false],
      recentWeights: [65.0, 64.2, 63.5, 62.8, 62.0],
      weightChange: -3.0,
    ),
    'demo@fitness.com': UserProgressData(
      workoutsThisWeek: 2,
      workoutsThisMonth: 6,
      caloriesBurnedThisWeek: 800,
      caloriesBurnedThisMonth: 2400,
      consistencyPercent: 43,
      weeklyWorkoutDays: [true, false, false, true, false, false, false],
      recentWeights: [74.0, 74.5, 74.8, 75.0, 75.0],
      weightChange: 1.0,
    ),
    'test@test.com': UserProgressData(
      workoutsThisWeek: 1,
      workoutsThisMonth: 2,
      caloriesBurnedThisWeek: 400,
      caloriesBurnedThisMonth: 800,
      consistencyPercent: 14,
      weeklyWorkoutDays: [false, false, false, false, false, true, false],
      recentWeights: [80.0, 80.0, 80.0, 80.0, 80.0],
      weightChange: 0.0,
    ),
  };

  static final Map<String, UserNutritionData> _userNutrition = {
    'admin@fitness.com': UserNutritionData(
      dailyCalorieTarget: 2800,
      caloriesConsumedToday: 2150,
      proteinTarget: 180,
      proteinConsumed: 145,
      carbsTarget: 320,
      carbsConsumed: 240,
      fatsTarget: 85,
      fatsConsumed: 68,
    ),
    'premium@fitness.com': UserNutritionData(
      dailyCalorieTarget: 1800,
      caloriesConsumedToday: 1420,
      proteinTarget: 120,
      proteinConsumed: 95,
      carbsTarget: 180,
      carbsConsumed: 145,
      fatsTarget: 55,
      fatsConsumed: 42,
    ),
    'demo@fitness.com': UserNutritionData(
      dailyCalorieTarget: 2600,
      caloriesConsumedToday: 1850,
      proteinTarget: 165,
      proteinConsumed: 110,
      carbsTarget: 290,
      carbsConsumed: 210,
      fatsTarget: 75,
      fatsConsumed: 55,
    ),
    'test@test.com': UserNutritionData(
      dailyCalorieTarget: 2200,
      caloriesConsumedToday: 1200,
      proteinTarget: 140,
      proteinConsumed: 60,
      carbsTarget: 250,
      carbsConsumed: 140,
      fatsTarget: 65,
      fatsConsumed: 35,
    ),
  };

  // Current logged in user email
  static String? _currentUserEmail;

  static final Map<String, List<WorkoutHistoryEntry>> _workoutHistory = {};
  
  // Last workout date for streak tracking
  static final Map<String, DateTime?> _lastWorkoutDate = {};
  
  // Listeners for data changes
  static final List<Function()> _listeners = [];
  
  static void addListener(Function() listener) {
    _listeners.add(listener);
  }
  
  static void removeListener(Function() listener) {
    _listeners.remove(listener);
  }
  
  static void _notifyListeners() {
    for (final listener in _listeners) {
      listener();
    }
  }

  static void setCurrentUser(String email) {
    _currentUserEmail = email.toLowerCase();
  }

  static void clearCurrentUser() {
    _currentUserEmail = null;
  }

  static void completeWorkout({required int exercisesCompleted, required int caloriesBurned}) {
    if (_currentUserEmail == null) return;
    
    final profile = _userProfiles[_currentUserEmail];
    final progress = _userProgress[_currentUserEmail];
    final now = DateTime.now();
    _workoutHistory.putIfAbsent(_currentUserEmail!, () => _createSampleWorkoutHistory(
      profile: profile,
      progress: progress,
      now: now,
    ));
    _workoutHistory[_currentUserEmail!]!.add(
      WorkoutHistoryEntry(date: now, caloriesBurned: caloriesBurned),
    );

    if (profile != null) {
      final newStreak = nextWorkoutStreak(
        workout: now,
        lastWorkout: _lastWorkoutDate[_currentUserEmail!],
        currentStreak: profile.currentStreak,
      );
      _lastWorkoutDate[_currentUserEmail!] = now;
      
      _userProfiles[_currentUserEmail!] = profile.copyWith(
        workoutsCompleted: profile.workoutsCompleted + 1,
        totalCaloriesBurned: profile.totalCaloriesBurned + caloriesBurned,
        currentStreak: newStreak,
      );
    }
    
    if (progress != null) {
      final newWeeklyDays = List<bool>.from(progress.weeklyWorkoutDays);
      final todayIndex = now.weekday - 1;
      if (todayIndex >= 0 && todayIndex < 7) {
        newWeeklyDays[todayIndex] = true;
      }
      
      final completedDays = newWeeklyDays.where((d) => d).length;
      final consistency = workoutCompletionPercent(
        completed: completedDays,
        scheduled: 7,
      ).round();
      
      _userProgress[_currentUserEmail!] = UserProgressData(
        workoutsThisWeek: progress.workoutsThisWeek + 1,
        workoutsThisMonth: progress.workoutsThisMonth + 1,
        caloriesBurnedThisWeek: progress.caloriesBurnedThisWeek + caloriesBurned,
        caloriesBurnedThisMonth: progress.caloriesBurnedThisMonth + caloriesBurned,
        consistencyPercent: consistency,
        weeklyWorkoutDays: newWeeklyDays,
        recentWeights: progress.recentWeights,
        weightChange: progress.weightChange,
      );
    }
    
    // Notify listeners that data changed
    _notifyListeners();
  }

  static List<WorkoutHistoryEntry> getCurrentUserWorkoutHistory() {
    final email = _currentUserEmail;
    if (email == null) return const [];
    return List.unmodifiable(_workoutHistory.putIfAbsent(email, () {
      return _createSampleWorkoutHistory(
        profile: _userProfiles[email],
        progress: _userProgress[email],
        now: DateTime.now(),
      );
    }));
  }

  static List<WorkoutHistoryEntry> _createSampleWorkoutHistory({
    required UserProfileData? profile,
    required UserProgressData? progress,
    required DateTime now,
  }) {
    if (profile == null || progress == null) return [];
    final monthCount = progress.workoutsThisMonth.clamp(0, 31).toInt();
    final weekCount = progress.workoutsThisWeek.clamp(0, monthCount).toInt();
    final entries = <WorkoutHistoryEntry>[];
    final monthlyCalories = progress.caloriesBurnedThisMonth;
    final oldCount = (profile.workoutsCompleted - monthCount).clamp(0, 10000).toInt();
    final oldCalories = (profile.totalCaloriesBurned - monthlyCalories).clamp(0, 100000000).toInt();

    for (var i = 0; i < monthCount; i++) {
      final daysAgo = i < weekCount
          ? ((now.weekday - 1) - (i % now.weekday)).clamp(0, now.day - 1).toInt()
          : (7 + ((i - weekCount) * 23 ~/ (monthCount - weekCount).clamp(1, 10000)))
              .clamp(0, now.day - 1)
              .toInt();
      final calories = monthCount == 0
          ? 0
          : monthlyCalories ~/ monthCount + (i < monthlyCalories % monthCount ? 1 : 0);
      entries.add(WorkoutHistoryEntry(
        date: DateTime(now.year, now.month, now.day).subtract(Duration(days: daysAgo)),
        caloriesBurned: calories,
      ));
    }

    for (var i = 0; i < oldCount; i++) {
      final daysAgo = (31 + (i * 334 ~/ oldCount.clamp(1, 10000))).toInt();
      final calories = oldCount == 0
          ? 0
          : oldCalories ~/ oldCount + (i < oldCalories % oldCount ? 1 : 0);
      entries.add(WorkoutHistoryEntry(
        date: DateTime(now.year, now.month, now.day).subtract(Duration(days: daysAgo)),
        caloriesBurned: calories,
      ));
    }
    return entries;
  }

  static UserProfileData? getCurrentUserProfile() {
    if (_currentUserEmail == null) return null;
    return _userProfiles[_currentUserEmail] ?? _createDefaultProfile(_currentUserEmail!);
  }

  static UserProgressData? getCurrentUserProgress() {
    if (_currentUserEmail == null) return null;
    return _userProgress[_currentUserEmail] ?? _createDefaultProgress();
  }

  static UserNutritionData? getCurrentUserNutrition() {
    if (_currentUserEmail == null) return null;
    return _userNutrition[_currentUserEmail] ?? _createDefaultNutrition();
  }

  static UserProfileData? getUserProfile(String email) {
    return _userProfiles[email.toLowerCase()];
  }

  static void updateUserProfile(String email, UserProfileData profile) {
    _userProfiles[email.toLowerCase()] = profile;
    
    // Also update progress data with new weight info
    final existingProgress = _userProgress[email.toLowerCase()];
    if (existingProgress != null) {
      final oldWeights = existingProgress.recentWeights;
      final newWeights = List<double>.from(oldWeights);
      
      // Add new weight if different from last
      if (newWeights.isEmpty || newWeights.last != profile.weight) {
        newWeights.add(profile.weight);
        if (newWeights.length > 5) {
          newWeights.removeAt(0);
        }
      }
      
      // Calculate weight change
      final weightChange = newWeights.length >= 2 
          ? newWeights.last - newWeights.first 
          : 0.0;
      
      _userProgress[email.toLowerCase()] = UserProgressData(
        workoutsThisWeek: existingProgress.workoutsThisWeek,
        workoutsThisMonth: existingProgress.workoutsThisMonth,
        caloriesBurnedThisWeek: existingProgress.caloriesBurnedThisWeek,
        caloriesBurnedThisMonth: existingProgress.caloriesBurnedThisMonth,
        consistencyPercent: existingProgress.consistencyPercent,
        weeklyWorkoutDays: existingProgress.weeklyWorkoutDays,
        recentWeights: newWeights,
        weightChange: weightChange,
      );
    }
  }

  static UserProfileData _createDefaultProfile(String email) {
    return UserProfileData(
      email: email,
      displayName: email.split('@').first,
      role: UserRole.free,
      photoUrl: null,
      age: 25,
      gender: Gender.male,
      weight: 70.0,
      height: 170,
      fitnessGoal: FitnessGoal.maintain,
      activityLevel: ActivityLevel.moderate,
      workoutsCompleted: 0,
      totalCaloriesBurned: 0,
      currentStreak: 0,
      memberSince: DateTime.now(),
      bmi: 24.2,
      bmr: 1700,
      tdee: 2635,
      dailyCalorieTarget: 2200,
      weightHistory: [70.0],
    );
  }

  static UserProgressData _createDefaultProgress() {
    // Give new users some starter progress to make the app feel alive
    return UserProgressData(
      workoutsThisWeek: 2,
      workoutsThisMonth: 5,
      caloriesBurnedThisWeek: 650,
      caloriesBurnedThisMonth: 1800,
      consistencyPercent: 29,
      weeklyWorkoutDays: [true, false, true, false, false, false, false],
      recentWeights: [70.0, 70.0, 70.0, 70.0, 70.0],
      weightChange: 0.0,
    );
  }

  static UserNutritionData _createDefaultNutrition() {
    return UserNutritionData(
      dailyCalorieTarget: 2200,
      caloriesConsumedToday: 1200,
      proteinTarget: 140,
      proteinConsumed: 65,
      carbsTarget: 250,
      carbsConsumed: 120,
      fatsTarget: 65,
      fatsConsumed: 35,
    );
  }
  
  /// Create a new user with initial progress data
  static void createNewUser(String email, UserProfileData profile) {
    final emailLower = email.toLowerCase();
    _userProfiles[emailLower] = profile;
    
    // Create progress data based on user's weight
    _userProgress[emailLower] = UserProgressData(
      workoutsThisWeek: 2,
      workoutsThisMonth: 5,
      caloriesBurnedThisWeek: 650,
      caloriesBurnedThisMonth: 1800,
      consistencyPercent: 29,
      weeklyWorkoutDays: [true, false, true, false, false, false, false],
      recentWeights: [profile.weight, profile.weight, profile.weight, profile.weight, profile.weight],
      weightChange: 0.0,
    );
    
    // Create nutrition data based on user's calorie target
    _userNutrition[emailLower] = UserNutritionData(
      dailyCalorieTarget: profile.dailyCalorieTarget,
      caloriesConsumedToday: (profile.dailyCalorieTarget * 0.6).round(),
      proteinTarget: (profile.dailyCalorieTarget * 0.06).round(),
      proteinConsumed: (profile.dailyCalorieTarget * 0.03).round(),
      carbsTarget: (profile.dailyCalorieTarget * 0.11).round(),
      carbsConsumed: (profile.dailyCalorieTarget * 0.06).round(),
      fatsTarget: (profile.dailyCalorieTarget * 0.03).round(),
      fatsConsumed: (profile.dailyCalorieTarget * 0.015).round(),
    );
    
    _notifyListeners();
  }

  // User workout plans
  static final Map<String, UserWorkoutData> _userWorkouts = {
    'admin@fitness.com': UserWorkoutData(
      planName: 'Advanced Full Body',
      planDescription: 'High-intensity program for experienced athletes',
      estimatedCaloriesPerWorkout: 550,
      workoutDurationMinutes: 60,
      weeklyPlan: [
        DayWorkout(dayName: 'Monday', isRestDay: false, focusArea: 'Push Day', exercises: [
          WorkoutExercise(name: 'Bench Press', sets: 4, reps: 8),
          WorkoutExercise(name: 'Overhead Press', sets: 4, reps: 10),
          WorkoutExercise(name: 'Incline Dumbbell Press', sets: 3, reps: 12),
          WorkoutExercise(name: 'Tricep Dips', sets: 3, reps: 15),
          WorkoutExercise(name: 'Push-ups', sets: 3, reps: 20),
        ]),
        DayWorkout(dayName: 'Tuesday', isRestDay: false, focusArea: 'Pull Day', exercises: [
          WorkoutExercise(name: 'Deadlift', sets: 4, reps: 6),
          WorkoutExercise(name: 'Pull-ups', sets: 4, reps: 10),
          WorkoutExercise(name: 'Barbell Rows', sets: 4, reps: 10),
          WorkoutExercise(name: 'Face Pulls', sets: 3, reps: 15),
          WorkoutExercise(name: 'Bicep Curls', sets: 3, reps: 12),
        ]),
        DayWorkout(dayName: 'Wednesday', isRestDay: false, focusArea: 'Legs', exercises: [
          WorkoutExercise(name: 'Squats', sets: 4, reps: 8),
          WorkoutExercise(name: 'Lunges', sets: 3, reps: 12),
          WorkoutExercise(name: 'Leg Press', sets: 4, reps: 12),
          WorkoutExercise(name: 'Leg Curls', sets: 3, reps: 15),
          WorkoutExercise(name: 'Calf Raises', sets: 4, reps: 20),
        ]),
        DayWorkout(dayName: 'Thursday', isRestDay: true),
        DayWorkout(dayName: 'Friday', isRestDay: false, focusArea: 'Upper Body', exercises: [
          WorkoutExercise(name: 'Bench Press', sets: 4, reps: 10),
          WorkoutExercise(name: 'Pull-ups', sets: 4, reps: 12),
          WorkoutExercise(name: 'Shoulder Press', sets: 3, reps: 12),
          WorkoutExercise(name: 'Dumbbell Rows', sets: 3, reps: 12),
          WorkoutExercise(name: 'Plank', sets: 3, reps: 1, durationSeconds: 60),
        ]),
        DayWorkout(dayName: 'Saturday', isRestDay: false, focusArea: 'HIIT Cardio', exercises: [
          WorkoutExercise(name: 'Burpees', sets: 4, reps: 15),
          WorkoutExercise(name: 'Mountain Climbers', sets: 4, reps: 30),
          WorkoutExercise(name: 'Jump Squats', sets: 4, reps: 20),
          WorkoutExercise(name: 'High Knees', sets: 4, reps: 1, durationSeconds: 45),
          WorkoutExercise(name: 'Plank', sets: 3, reps: 1, durationSeconds: 60),
        ]),
        DayWorkout(dayName: 'Sunday', isRestDay: true),
      ],
    ),
    'premium@fitness.com': UserWorkoutData(
      planName: 'Weight Loss Program',
      planDescription: 'Fat-burning workouts with cardio focus',
      estimatedCaloriesPerWorkout: 450,
      workoutDurationMinutes: 45,
      weeklyPlan: [
        DayWorkout(dayName: 'Monday', isRestDay: false, focusArea: 'Full Body Burn', exercises: [
          WorkoutExercise(name: 'Jumping Jacks', sets: 3, reps: 30),
          WorkoutExercise(name: 'Squats', sets: 3, reps: 15),
          WorkoutExercise(name: 'Push-ups', sets: 3, reps: 12),
          WorkoutExercise(name: 'Lunges', sets: 3, reps: 12),
          WorkoutExercise(name: 'Plank', sets: 3, reps: 1, durationSeconds: 45),
        ]),
        DayWorkout(dayName: 'Tuesday', isRestDay: false, focusArea: 'Cardio HIIT', exercises: [
          WorkoutExercise(name: 'Burpees', sets: 4, reps: 12),
          WorkoutExercise(name: 'Mountain Climbers', sets: 4, reps: 25),
          WorkoutExercise(name: 'High Knees', sets: 4, reps: 1, durationSeconds: 30),
          WorkoutExercise(name: 'Jump Squats', sets: 3, reps: 15),
        ]),
        DayWorkout(dayName: 'Wednesday', isRestDay: true),
        DayWorkout(dayName: 'Thursday', isRestDay: false, focusArea: 'Lower Body', exercises: [
          WorkoutExercise(name: 'Squats', sets: 4, reps: 15),
          WorkoutExercise(name: 'Lunges', sets: 3, reps: 12),
          WorkoutExercise(name: 'Glute Bridges', sets: 3, reps: 15),
          WorkoutExercise(name: 'Calf Raises', sets: 3, reps: 20),
        ]),
        DayWorkout(dayName: 'Friday', isRestDay: false, focusArea: 'Upper Body Tone', exercises: [
          WorkoutExercise(name: 'Push-ups', sets: 3, reps: 15),
          WorkoutExercise(name: 'Tricep Dips', sets: 3, reps: 12),
          WorkoutExercise(name: 'Bicep Curls', sets: 3, reps: 12),
          WorkoutExercise(name: 'Shoulder Press', sets: 3, reps: 12),
        ]),
        DayWorkout(dayName: 'Saturday', isRestDay: true),
        DayWorkout(dayName: 'Sunday', isRestDay: false, focusArea: 'Active Recovery', exercises: [
          WorkoutExercise(name: 'Walking', sets: 1, reps: 1, durationSeconds: 1800),
          WorkoutExercise(name: 'Stretching', sets: 1, reps: 1, durationSeconds: 900),
        ]),
      ],
    ),
    'demo@fitness.com': UserWorkoutData(
      planName: 'Muscle Building Starter',
      planDescription: 'Progressive strength training for beginners',
      estimatedCaloriesPerWorkout: 350,
      workoutDurationMinutes: 40,
      weeklyPlan: [
        DayWorkout(dayName: 'Monday', isRestDay: false, focusArea: 'Chest & Triceps', exercises: [
          WorkoutExercise(name: 'Push-ups', sets: 3, reps: 10),
          WorkoutExercise(name: 'Bench Press', sets: 3, reps: 10),
          WorkoutExercise(name: 'Tricep Dips', sets: 3, reps: 10),
        ]),
        DayWorkout(dayName: 'Tuesday', isRestDay: true),
        DayWorkout(dayName: 'Wednesday', isRestDay: false, focusArea: 'Back & Biceps', exercises: [
          WorkoutExercise(name: 'Pull-ups', sets: 3, reps: 8),
          WorkoutExercise(name: 'Dumbbell Rows', sets: 3, reps: 10),
          WorkoutExercise(name: 'Bicep Curls', sets: 3, reps: 12),
        ]),
        DayWorkout(dayName: 'Thursday', isRestDay: true),
        DayWorkout(dayName: 'Friday', isRestDay: false, focusArea: 'Legs & Core', exercises: [
          WorkoutExercise(name: 'Squats', sets: 3, reps: 12),
          WorkoutExercise(name: 'Lunges', sets: 3, reps: 10),
          WorkoutExercise(name: 'Plank', sets: 3, reps: 1, durationSeconds: 30),
        ]),
        DayWorkout(dayName: 'Saturday', isRestDay: true),
        DayWorkout(dayName: 'Sunday', isRestDay: true),
      ],
    ),
    'test@test.com': UserWorkoutData(
      planName: 'Getting Started',
      planDescription: 'Simple exercises to build a habit',
      estimatedCaloriesPerWorkout: 200,
      workoutDurationMinutes: 20,
      weeklyPlan: [
        DayWorkout(dayName: 'Monday', isRestDay: false, focusArea: 'Basic Workout', exercises: [
          WorkoutExercise(name: 'Push-ups', sets: 2, reps: 8),
          WorkoutExercise(name: 'Squats', sets: 2, reps: 10),
          WorkoutExercise(name: 'Plank', sets: 2, reps: 1, durationSeconds: 20),
        ]),
        DayWorkout(dayName: 'Tuesday', isRestDay: true),
        DayWorkout(dayName: 'Wednesday', isRestDay: false, focusArea: 'Light Cardio', exercises: [
          WorkoutExercise(name: 'Jumping Jacks', sets: 2, reps: 20),
          WorkoutExercise(name: 'High Knees', sets: 2, reps: 1, durationSeconds: 20),
        ]),
        DayWorkout(dayName: 'Thursday', isRestDay: true),
        DayWorkout(dayName: 'Friday', isRestDay: false, focusArea: 'Strength Basics', exercises: [
          WorkoutExercise(name: 'Push-ups', sets: 2, reps: 10),
          WorkoutExercise(name: 'Lunges', sets: 2, reps: 8),
        ]),
        DayWorkout(dayName: 'Saturday', isRestDay: true),
        DayWorkout(dayName: 'Sunday', isRestDay: true),
      ],
    ),
  };

  static UserWorkoutData? getCurrentUserWorkout() {
    if (_currentUserEmail == null) return null;
    return _userWorkouts[_currentUserEmail] ?? _createDefaultWorkout();
  }

  static UserWorkoutData _createDefaultWorkout() {
    return UserWorkoutData(
      planName: 'Beginner Plan',
      planDescription: 'Start your fitness journey',
      estimatedCaloriesPerWorkout: 200,
      workoutDurationMinutes: 30,
      weeklyPlan: [
        DayWorkout(dayName: 'Monday', isRestDay: false, focusArea: 'Full Body', exercises: [
          WorkoutExercise(name: 'Push-ups', sets: 2, reps: 10),
          WorkoutExercise(name: 'Squats', sets: 2, reps: 12),
        ]),
        DayWorkout(dayName: 'Tuesday', isRestDay: true),
        DayWorkout(dayName: 'Wednesday', isRestDay: false, focusArea: 'Cardio', exercises: [
          WorkoutExercise(name: 'Jumping Jacks', sets: 3, reps: 20),
        ]),
        DayWorkout(dayName: 'Thursday', isRestDay: true),
        DayWorkout(dayName: 'Friday', isRestDay: false, focusArea: 'Strength', exercises: [
          WorkoutExercise(name: 'Lunges', sets: 2, reps: 10),
        ]),
        DayWorkout(dayName: 'Saturday', isRestDay: true),
        DayWorkout(dayName: 'Sunday', isRestDay: true),
      ],
    );
  }
}

class UserProfileData {
  final String email;
  final String displayName;
  final UserRole role;
  final String? photoUrl;
  final int age;
  final Gender gender;
  final double weight;
  final double height;
  final FitnessGoal fitnessGoal;
  final ActivityLevel activityLevel;
  final int workoutsCompleted;
  final int totalCaloriesBurned;
  final int currentStreak;
  final DateTime memberSince;
  final double bmi;
  final int bmr;
  final int tdee;
  final int dailyCalorieTarget;
  final List<double> weightHistory;

  UserProfileData({
    required this.email,
    required this.displayName,
    required this.role,
    this.photoUrl,
    required this.age,
    required this.gender,
    required this.weight,
    required this.height,
    required this.fitnessGoal,
    required this.activityLevel,
    required this.workoutsCompleted,
    required this.totalCaloriesBurned,
    required this.currentStreak,
    required this.memberSince,
    required this.bmi,
    required this.bmr,
    required this.tdee,
    required this.dailyCalorieTarget,
    required this.weightHistory,
  });

  String get goalDisplayName {
    switch (fitnessGoal) {
      case FitnessGoal.loseWeight:
        return 'Lose Weight';
      case FitnessGoal.gainMuscle:
        return 'Build Muscle';
      case FitnessGoal.maintain:
        return 'Stay Healthy';
    }
  }

  UserProfileData copyWith({
    String? email,
    String? displayName,
    UserRole? role,
    String? photoUrl,
    int? age,
    Gender? gender,
    double? weight,
    double? height,
    FitnessGoal? fitnessGoal,
    ActivityLevel? activityLevel,
    int? workoutsCompleted,
    int? totalCaloriesBurned,
    int? currentStreak,
    DateTime? memberSince,
    double? bmi,
    int? bmr,
    int? tdee,
    int? dailyCalorieTarget,
    List<double>? weightHistory,
  }) {
    return UserProfileData(
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      role: role ?? this.role,
      photoUrl: photoUrl ?? this.photoUrl,
      age: age ?? this.age,
      gender: gender ?? this.gender,
      weight: weight ?? this.weight,
      height: height ?? this.height,
      fitnessGoal: fitnessGoal ?? this.fitnessGoal,
      activityLevel: activityLevel ?? this.activityLevel,
      workoutsCompleted: workoutsCompleted ?? this.workoutsCompleted,
      totalCaloriesBurned: totalCaloriesBurned ?? this.totalCaloriesBurned,
      currentStreak: currentStreak ?? this.currentStreak,
      memberSince: memberSince ?? this.memberSince,
      bmi: bmi ?? this.bmi,
      bmr: bmr ?? this.bmr,
      tdee: tdee ?? this.tdee,
      dailyCalorieTarget: dailyCalorieTarget ?? this.dailyCalorieTarget,
      weightHistory: weightHistory ?? this.weightHistory,
    );
  }
}

class UserProgressData {
  final int workoutsThisWeek;
  final int workoutsThisMonth;
  final int caloriesBurnedThisWeek;
  final int caloriesBurnedThisMonth;
  final int consistencyPercent;
  final List<bool> weeklyWorkoutDays;
  final List<double> recentWeights;
  final double weightChange;

  UserProgressData({
    required this.workoutsThisWeek,
    required this.workoutsThisMonth,
    required this.caloriesBurnedThisWeek,
    required this.caloriesBurnedThisMonth,
    required this.consistencyPercent,
    required this.weeklyWorkoutDays,
    required this.recentWeights,
    required this.weightChange,
  });
}

class UserNutritionData {
  final int dailyCalorieTarget;
  final int caloriesConsumedToday;
  final int proteinTarget;
  final int proteinConsumed;
  final int carbsTarget;
  final int carbsConsumed;
  final int fatsTarget;
  final int fatsConsumed;

  UserNutritionData({
    required this.dailyCalorieTarget,
    required this.caloriesConsumedToday,
    required this.proteinTarget,
    required this.proteinConsumed,
    required this.carbsTarget,
    required this.carbsConsumed,
    required this.fatsTarget,
    required this.fatsConsumed,
  });

  int get caloriesRemaining => dailyCalorieTarget - caloriesConsumedToday;
  double get calorieProgress => caloriesConsumedToday / dailyCalorieTarget;
}

class UserWorkoutData {
  final String planName;
  final String planDescription;
  final int estimatedCaloriesPerWorkout;
  final int workoutDurationMinutes;
  final List<DayWorkout> weeklyPlan;

  UserWorkoutData({
    required this.planName,
    required this.planDescription,
    required this.estimatedCaloriesPerWorkout,
    required this.workoutDurationMinutes,
    required this.weeklyPlan,
  });
}

class DayWorkout {
  final String dayName;
  final bool isRestDay;
  final String? focusArea;
  final List<WorkoutExercise> exercises;

  DayWorkout({
    required this.dayName,
    required this.isRestDay,
    this.focusArea,
    this.exercises = const [],
  });
}

class WorkoutExercise {
  final String name;
  final int sets;
  final int reps;
  final int? durationSeconds;

  WorkoutExercise({
    required this.name,
    required this.sets,
    required this.reps,
    this.durationSeconds,
  });
}
