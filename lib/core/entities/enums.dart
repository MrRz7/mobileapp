/// Gender options for BMR calculation
enum Gender {
  male,
  female,
  other;
  
  String get displayName {
    switch (this) {
      case Gender.male:
        return 'Male';
      case Gender.female:
        return 'Female';
      case Gender.other:
        return 'Other';
    }
  }
}

/// User's fitness goal
enum FitnessGoal {
  loseWeight,
  gainMuscle,
  maintain;
  
  String get displayName {
    switch (this) {
      case FitnessGoal.loseWeight:
        return 'Lose Weight';
      case FitnessGoal.gainMuscle:
        return 'Gain Muscle';
      case FitnessGoal.maintain:
        return 'Maintain';
    }
  }
}

/// User's activity level for TDEE calculation
enum ActivityLevel {
  sedentary,
  light,
  moderate,
  active,
  veryActive;
  
  String get displayName {
    switch (this) {
      case ActivityLevel.sedentary:
        return 'Sedentary (little or no exercise)';
      case ActivityLevel.light:
        return 'Light (exercise 1-3 days/week)';
      case ActivityLevel.moderate:
        return 'Moderate (exercise 3-5 days/week)';
      case ActivityLevel.active:
        return 'Active (exercise 6-7 days/week)';
      case ActivityLevel.veryActive:
        return 'Very Active (hard exercise daily)';
    }
  }
  
  double get factor {
    switch (this) {
      case ActivityLevel.sedentary:
        return 1.2;
      case ActivityLevel.light:
        return 1.375;
      case ActivityLevel.moderate:
        return 1.55;
      case ActivityLevel.active:
        return 1.725;
      case ActivityLevel.veryActive:
        return 1.9;
    }
  }
}

/// BMI category classification
enum BmiCategory {
  underweight,
  normal,
  overweight,
  obese;
  
  String get displayName {
    switch (this) {
      case BmiCategory.underweight:
        return 'Underweight';
      case BmiCategory.normal:
        return 'Normal';
      case BmiCategory.overweight:
        return 'Overweight';
      case BmiCategory.obese:
        return 'Obese';
    }
  }
}

/// Type of workout session
enum WorkoutType {
  cardio,
  strength,
  mixed;
  
  String get displayName {
    switch (this) {
      case WorkoutType.cardio:
        return 'Cardio';
      case WorkoutType.strength:
        return 'Strength Training';
      case WorkoutType.mixed:
        return 'Mixed';
    }
  }
}

/// Type of meal
enum MealType {
  breakfast,
  lunch,
  dinner,
  snack;
  
  String get displayName {
    switch (this) {
      case MealType.breakfast:
        return 'Breakfast';
      case MealType.lunch:
        return 'Lunch';
      case MealType.dinner:
        return 'Dinner';
      case MealType.snack:
        return 'Snack';
    }
  }
}

/// Days of the week
enum DayOfWeek {
  monday,
  tuesday,
  wednesday,
  thursday,
  friday,
  saturday,
  sunday;
  
  String get displayName {
    switch (this) {
      case DayOfWeek.monday:
        return 'Monday';
      case DayOfWeek.tuesday:
        return 'Tuesday';
      case DayOfWeek.wednesday:
        return 'Wednesday';
      case DayOfWeek.thursday:
        return 'Thursday';
      case DayOfWeek.friday:
        return 'Friday';
      case DayOfWeek.saturday:
        return 'Saturday';
      case DayOfWeek.sunday:
        return 'Sunday';
    }
  }
  
  String get shortName {
    switch (this) {
      case DayOfWeek.monday:
        return 'Mon';
      case DayOfWeek.tuesday:
        return 'Tue';
      case DayOfWeek.wednesday:
        return 'Wed';
      case DayOfWeek.thursday:
        return 'Thu';
      case DayOfWeek.friday:
        return 'Fri';
      case DayOfWeek.saturday:
        return 'Sat';
      case DayOfWeek.sunday:
        return 'Sun';
    }
  }
}
