/// Application-wide constants
class AppConstants {
  // Profile Validation Bounds
  static const double minWeight = 20.0;
  static const double maxWeight = 300.0;
  static const double minHeight = 100.0;
  static const double maxHeight = 250.0;
  static const int minAge = 13;
  static const int maxAge = 120;
  
  // BMI Categories
  static const double bmiUnderweightThreshold = 18.5;
  static const double bmiNormalThreshold = 25.0;
  static const double bmiOverweightThreshold = 30.0;
  
  // Activity Factors for TDEE
  static const double activityFactorSedentary = 1.2;
  static const double activityFactorLight = 1.375;
  static const double activityFactorModerate = 1.55;
  static const double activityFactorActive = 1.725;
  static const double activityFactorVeryActive = 1.9;
  
  // Calorie Adjustments
  static const int calorieDeficitForWeightLoss = 500;
  static const int calorieSurplusForMuscleGain = 300;
  
  // Training Plan
  static const int minWorkoutDaysPerWeek = 3;
  static const int maxWorkoutDaysPerWeek = 5;
  static const int maxConsecutiveWorkoutDays = 3;
  static const int minWorkoutDurationMinutes = 30;
  static const int maxWorkoutDurationMinutes = 60;
  
  // Plan Adaptation Triggers
  static const double weightChangeTriggerKg = 2.0;
  static const int missedWorkoutsTrigger = 3;
  static const int perfectWeeksForIntensityIncrease = 2;
  
  // Macronutrient Splits (percentages)
  static const Map<String, Map<String, int>> macroSplits = {
    'loseWeight': {'protein': 40, 'carbs': 30, 'fats': 30},
    'gainMuscle': {'protein': 30, 'carbs': 45, 'fats': 25},
    'maintain': {'protein': 30, 'carbs': 40, 'fats': 30},
  };
  
  // Calorie per gram
  static const int caloriesPerGramProtein = 4;
  static const int caloriesPerGramCarbs = 4;
  static const int caloriesPerGramFat = 9;
  
  // Meal suggestion tolerance
  static const double mealCalorieTolerance = 0.10; // 10%
}
