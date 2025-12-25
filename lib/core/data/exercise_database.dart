/// Database of exercises with proper GIFs and instructions
class ExerciseDatabase {
  static final Map<String, ExerciseData> exercises = {
    // Strength Exercises
    'push-ups': ExerciseData(
      name: 'Push-ups',
      gifUrl: 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Push-Up.gif',
      videoUrl: 'https://www.youtube.com/watch?v=IODxDxX7oi4',
      muscleGroups: ['Chest', 'Triceps', 'Shoulders'],
      instructions: [
        'Start in a plank position with hands shoulder-width apart',
        'Keep your body in a straight line from head to heels',
        'Lower your chest to the ground by bending your elbows',
        'Push back up to the starting position',
        'Keep your core engaged throughout the movement',
      ],
      tips: 'Keep your elbows at a 45-degree angle to protect your shoulders',
      difficulty: 'Beginner',
      caloriesPerMinute: 7,
    ),
    'squats': ExerciseData(
      name: 'Squats',
      gifUrl: 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Squat.gif',
      videoUrl: 'https://www.youtube.com/watch?v=aclHkVaku9U',
      muscleGroups: ['Quadriceps', 'Glutes', 'Hamstrings'],
      instructions: [
        'Stand with feet shoulder-width apart',
        'Keep your chest up and core engaged',
        'Lower your body by bending your knees and hips',
        'Go down until thighs are parallel to the ground',
        'Push through your heels to return to standing',
      ],
      tips: 'Keep your knees tracking over your toes, not caving inward',
      difficulty: 'Beginner',
      caloriesPerMinute: 8,
    ),
    'lunges': ExerciseData(
      name: 'Lunges',
      gifUrl: 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Lunge.gif',
      videoUrl: 'https://www.youtube.com/watch?v=QOVaHwm-Q6U',
      muscleGroups: ['Quadriceps', 'Glutes', 'Hamstrings'],
      instructions: [
        'Stand tall with feet hip-width apart',
        'Step forward with one leg',
        'Lower your hips until both knees are bent at 90 degrees',
        'Keep your front knee over your ankle',
        'Push back to the starting position',
      ],
      tips: 'Keep your torso upright and core engaged',
      difficulty: 'Beginner',
      caloriesPerMinute: 6,
    ),
    'plank': ExerciseData(
      name: 'Plank',
      gifUrl: 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Plank.gif',
      videoUrl: 'https://www.youtube.com/watch?v=pSHjTRCQxIw',
      muscleGroups: ['Core', 'Shoulders', 'Back'],
      instructions: [
        'Start in a push-up position on your forearms',
        'Keep your body in a straight line',
        'Engage your core and glutes',
        'Hold the position without letting hips sag',
        'Breathe steadily throughout',
      ],
      tips: 'Imagine pulling your belly button toward your spine',
      difficulty: 'Beginner',
      caloriesPerMinute: 4,
    ),
    'burpees': ExerciseData(
      name: 'Burpees',
      gifUrl: 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Burpee.gif',
      videoUrl: 'https://www.youtube.com/watch?v=TU8QYVW0gDU',
      muscleGroups: ['Full Body'],
      instructions: [
        'Start standing with feet shoulder-width apart',
        'Drop into a squat and place hands on the floor',
        'Jump feet back into a plank position',
        'Perform a push-up (optional)',
        'Jump feet forward and explode up with arms overhead',
      ],
      tips: 'Land softly to protect your joints',
      difficulty: 'Advanced',
      caloriesPerMinute: 12,
    ),
    'jumping jacks': ExerciseData(
      name: 'Jumping Jacks',
      gifUrl: 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Jumping-Jack.gif',
      videoUrl: 'https://www.youtube.com/watch?v=c4DAnQ6DtF8',
      muscleGroups: ['Full Body', 'Cardio'],
      instructions: [
        'Stand with feet together and arms at sides',
        'Jump while spreading legs and raising arms overhead',
        'Jump back to starting position',
        'Repeat in a continuous motion',
        'Keep a steady rhythm',
      ],
      tips: 'Land on the balls of your feet to reduce impact',
      difficulty: 'Beginner',
      caloriesPerMinute: 8,
    ),
    'mountain climbers': ExerciseData(
      name: 'Mountain Climbers',
      gifUrl: 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Mountain-Climber.gif',
      videoUrl: 'https://www.youtube.com/watch?v=nmwgirgXLYM',
      muscleGroups: ['Core', 'Shoulders', 'Cardio'],
      instructions: [
        'Start in a plank position',
        'Drive one knee toward your chest',
        'Quickly switch legs in a running motion',
        'Keep your hips level',
        'Maintain a fast pace',
      ],
      tips: 'Keep your core tight to prevent hip rotation',
      difficulty: 'Intermediate',
      caloriesPerMinute: 10,
    ),
    'high knees': ExerciseData(
      name: 'High Knees',
      gifUrl: 'https://fitnessprogramer.com/wp-content/uploads/2021/02/High-Knee-Run.gif',
      videoUrl: 'https://www.youtube.com/watch?v=D0jXfKhT0ng',
      muscleGroups: ['Legs', 'Core', 'Cardio'],
      instructions: [
        'Stand with feet hip-width apart',
        'Run in place, lifting knees to hip height',
        'Pump your arms in rhythm',
        'Land on the balls of your feet',
        'Maintain an upright posture',
      ],
      tips: 'Focus on lifting your knees, not just speed',
      difficulty: 'Beginner',
      caloriesPerMinute: 9,
    ),
    'dumbbell rows': ExerciseData(
      name: 'Dumbbell Rows',
      gifUrl: 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Dumbbell-Row.gif',
      videoUrl: 'https://www.youtube.com/watch?v=pYcpY20QaE8',
      muscleGroups: ['Back', 'Biceps'],
      instructions: [
        'Place one knee and hand on a bench',
        'Hold a dumbbell in the other hand',
        'Pull the weight up toward your hip',
        'Squeeze your back at the top',
        'Lower with control',
      ],
      tips: 'Keep your back flat and avoid rotating your torso',
      difficulty: 'Intermediate',
      caloriesPerMinute: 5,
    ),
    'bench press': ExerciseData(
      name: 'Bench Press',
      gifUrl: 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Barbell-Bench-Press.gif',
      videoUrl: 'https://www.youtube.com/watch?v=rT7DgCr-3pg',
      muscleGroups: ['Chest', 'Triceps', 'Shoulders'],
      instructions: [
        'Lie on a bench with feet flat on the floor',
        'Grip the bar slightly wider than shoulder-width',
        'Lower the bar to your mid-chest',
        'Press the bar back up to full extension',
        'Keep your shoulder blades squeezed together',
      ],
      tips: 'Keep your wrists straight and elbows at 45 degrees',
      difficulty: 'Intermediate',
      caloriesPerMinute: 6,
    ),
    'deadlifts': ExerciseData(
      name: 'Deadlifts',
      gifUrl: 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Barbell-Deadlift.gif',
      videoUrl: 'https://www.youtube.com/watch?v=op9kVnSso6Q',
      muscleGroups: ['Back', 'Glutes', 'Hamstrings'],
      instructions: [
        'Stand with feet hip-width apart, bar over mid-foot',
        'Bend at hips and knees to grip the bar',
        'Keep your back flat and chest up',
        'Drive through your heels to stand up',
        'Lower the bar with control',
      ],
      tips: 'Keep the bar close to your body throughout the lift',
      difficulty: 'Advanced',
      caloriesPerMinute: 8,
    ),
    'shoulder press': ExerciseData(
      name: 'Shoulder Press',
      gifUrl: 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Dumbbell-Shoulder-Press.gif',
      videoUrl: 'https://www.youtube.com/watch?v=qEwKCR5JCog',
      muscleGroups: ['Shoulders', 'Triceps'],
      instructions: [
        'Sit or stand with dumbbells at shoulder height',
        'Press the weights overhead',
        'Fully extend your arms without locking elbows',
        'Lower with control to starting position',
        'Keep your core engaged',
      ],
      tips: 'Avoid arching your lower back',
      difficulty: 'Intermediate',
      caloriesPerMinute: 5,
    ),
    'bicep curls': ExerciseData(
      name: 'Bicep Curls',
      gifUrl: 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Dumbbell-Curl.gif',
      videoUrl: 'https://www.youtube.com/watch?v=ykJmrZ5v0Oo',
      muscleGroups: ['Biceps'],
      instructions: [
        'Stand with dumbbells at your sides',
        'Keep your elbows close to your body',
        'Curl the weights up toward your shoulders',
        'Squeeze your biceps at the top',
        'Lower with control',
      ],
      tips: 'Avoid swinging the weights - use controlled motion',
      difficulty: 'Beginner',
      caloriesPerMinute: 4,
    ),
    'calf raises': ExerciseData(
      name: 'Calf Raises',
      gifUrl: 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Calf-Raise.gif',
      videoUrl: 'https://www.youtube.com/watch?v=gwLzBJYoWlI',
      muscleGroups: ['Calves'],
      instructions: [
        'Stand on a step with heels hanging off',
        'Rise up onto your toes',
        'Squeeze your calves at the top',
        'Lower your heels below the step',
        'Repeat in a controlled motion',
      ],
      tips: 'Go through full range of motion for best results',
      difficulty: 'Beginner',
      caloriesPerMinute: 3,
    ),
    'kettlebell swings': ExerciseData(
      name: 'Kettlebell Swings',
      gifUrl: 'https://fitnessprogramer.com/wp-content/uploads/2021/04/Kettlebell-Swing.gif',
      videoUrl: 'https://www.youtube.com/watch?v=YSxHifyI6s8',
      muscleGroups: ['Glutes', 'Hamstrings', 'Core'],
      instructions: [
        'Stand with feet wider than shoulder-width',
        'Hold kettlebell with both hands',
        'Hinge at hips and swing the bell between legs',
        'Drive hips forward to swing the bell up',
        'Let it swing back down and repeat',
      ],
      tips: 'Power comes from your hips, not your arms',
      difficulty: 'Intermediate',
      caloriesPerMinute: 10,
    ),
    'jump squats': ExerciseData(
      name: 'Jump Squats',
      gifUrl: 'https://fitnessprogramer.com/wp-content/uploads/2021/02/Jump-Squat.gif',
      videoUrl: 'https://www.youtube.com/watch?v=A-cFYWvaHr0',
      muscleGroups: ['Quadriceps', 'Glutes', 'Calves'],
      instructions: [
        'Start in a squat position',
        'Explode upward into a jump',
        'Reach your arms overhead',
        'Land softly back into a squat',
        'Immediately repeat',
      ],
      tips: 'Land with soft knees to absorb impact',
      difficulty: 'Intermediate',
      caloriesPerMinute: 11,
    ),
  };

  static ExerciseData? getExercise(String name) {
    final key = name.toLowerCase();
    for (final entry in exercises.entries) {
      if (key.contains(entry.key) || entry.key.contains(key)) {
        return entry.value;
      }
    }
    return null;
  }

  static String getGifUrl(String exerciseName) {
    final exercise = getExercise(exerciseName);
    return exercise?.gifUrl ?? 
      'https://fitnessprogramer.com/wp-content/uploads/2021/02/Push-Up.gif';
  }
}

class ExerciseData {
  final String name;
  final String gifUrl;
  final String videoUrl;
  final List<String> muscleGroups;
  final List<String> instructions;
  final String tips;
  final String difficulty;
  final int caloriesPerMinute;

  const ExerciseData({
    required this.name,
    required this.gifUrl,
    required this.videoUrl,
    required this.muscleGroups,
    required this.instructions,
    required this.tips,
    required this.difficulty,
    required this.caloriesPerMinute,
  });
}
