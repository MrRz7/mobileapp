# Adaptive Fitness Coach - Team Documentation

> **Archived coursework.** This discussion guide groups the code by role for
> a university presentation. I built the project independently. See the
> [README](README.md) for current authentication and setup instructions.

## Doctor Discussion Guide & Code Explanation

---

##  (Auth & Security Engineer)
 — Authentication & User Roles

---

## What Are You Responsible For?

| Responsibility | Description |
|----------------|-------------|
| **User Authentication** | Sign in, sign up, sign out flows |
| **Session State** | Managing logged-in user state across the app |
| **User Roles** | Free / Premium / Admin access control |
| **Demo Accounts** | Test accounts for demonstration |

---

## Authentication Flow Explanation

### Step-by-Step Flow:

```
1. User submits email & password
         ↓
2. UI dispatches SignInRequested event
         ↓
3. AuthBloc calls SignInUseCase
         ↓
4. Use case talks to AuthRepository
         ↓
5. Repository calls FirebaseAuthDataSource
         ↓
6. State emitted → UI reacts
```

### Visual Diagram:

```
┌─────────────────────────────────────────────────────────────────┐
│                     PRESENTATION LAYER                           │
│  ┌──────────────┐         ┌──────────────┐                      │
│  │  SignInPage  │ ──────▶ │   AuthBloc   │                      │
│  │  (UI Widget) │         │  (Events →   │                      │
│  │              │ ◀────── │   States)    │                      │
│  └──────────────┘         └──────────────┘                      │
└─────────────────────────────────────────────────────────────────┘
                                  │
                                  ▼
┌─────────────────────────────────────────────────────────────────┐
│                       DOMAIN LAYER                               │
│  ┌──────────────────────────────────────────────────────────┐   │
│  │                    SignInUseCase                          │   │
│  │  (Pure business logic - no Flutter dependencies)          │   │
│  └──────────────────────────────────────────────────────────┘   │
│                                  │                               │
│                                  ▼                               │
│  ┌──────────────────────────────────────────────────────────┐   │
│  │              AuthRepository (INTERFACE)                   │   │
│  └──────────────────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────────┘
                                  │
                                  ▼
┌─────────────────────────────────────────────────────────────────┐
│                        DATA LAYER                                │
│  ┌──────────────────────────────────────────────────────────┐   │
│  │                 AuthRepositoryImpl                        │   │
│  └──────────────────────────────────────────────────────────┘   │
│                                  │                               │
│                                  ▼                               │
│  ┌──────────────────────────────────────────────────────────┐   │
│  │            FirebaseAuthDataSource (INTERFACE)             │   │
│  └──────────────────────────────────────────────────────────┘   │
│                    ▲                        ▲                    │
│  ┌─────────────────┴──────┐  ┌─────────────┴────────────────┐   │
│  │  MockAuthDataSourceImpl │  │  FirebaseAuthDataSourceImpl  │   │
│  │  ✅ Currently Used      │  │  🔄 Ready for Production     │   │
│  └─────────────────────────┘  └──────────────────────────────┘   │
└─────────────────────────────────────────────────────────────────┘
```

### 🔑 Key Sentence (Say This Clearly):

> **"Authentication logic flows from Presentation → Domain → Data and NEVER the opposite."**

---

## Why BLoC Here and Not Cubit?

| Reason | Explanation |
|--------|-------------|
| **Multiple Events** | Auth has SignInRequested, SignUpRequested, SignOutRequested |
| **Strict State Transitions** | AuthInitial → AuthLoading → Authenticated/AuthError |
| **Complex Error Handling** | Different error types need different handling |

### Code Example - AuthBloc Events:

```dart
// lib/features/auth/presentation/bloc/auth_bloc.dart

// EVENTS - Multiple distinct actions
abstract class AuthEvent extends Equatable {}

class SignInRequested extends AuthEvent {
  final String email;
  final String password;
}

class SignUpRequested extends AuthEvent {
  final String email;
  final String password;
}

class SignOutRequested extends AuthEvent {}

// STATES - Strict transitions
abstract class AuthState extends Equatable {}

class AuthInitial extends AuthState {}
class AuthLoading extends AuthState {}
class Authenticated extends AuthState {
  final User user;
}
class Unauthenticated extends AuthState {}
class AuthError extends AuthState {
  final String message;
}
```

---

## User Roles Explanation

### Roles Defined Using Enum:

```dart
// lib/core/entities/user_role.dart

enum UserRole {
  free,      // Basic features only
  premium,   // All features + premium content
  admin      // Full access + admin panel
}
```

### Usage in the App:

| Usage | Implementation |
|-------|----------------|
| **Feature Access** | Check role before showing premium features |
| **Admin Panel Visibility** | Only show admin panel if role == admin |
| **Premium Feature Gating** | Lock advanced analytics for free users |

### Code Example - Role Enforcement:

```dart
// lib/features/profile/presentation/pages/profile_page.dart

// UI Level - Feature visibility
if (userRole == UserRole.admin)
  _buildAdminPanelButton(),

if (userRole == UserRole.premium || userRole == UserRole.admin)
  _buildPremiumFeatures(),

// Navigation Level - Page access
onTap: () {
  if (userRole == UserRole.admin) {
    Navigator.push(context, MaterialPageRoute(
      builder: (_) => const AdminPanelPage()
    ));
  }
}
```

### 🎓 Doctor Question:
**"Where is role logic enforced?"**

### ✅ Answer:
> "At BOTH state level (navigation control) AND UI level (feature visibility). This provides defense in depth."

---

## Demo Accounts (Very Important!)

### Explanation:
> Demo accounts allow testing without real registration and are stored in mock data sources.

### Available Demo Accounts:

| Email | Password | Role | Data |
|-------|----------|------|------|
| `demo@fitness.com` | `demo123` | Free | 8 workouts, 3-day streak |
| `admin@fitness.com` | `admin123` | Admin | 156 workouts, 24-day streak |
| `premium@fitness.com` | `premium123` | Premium | 48 workouts, 12-day streak |

### Code Location:

```dart
// lib/features/auth/data/datasources/mock_auth_datasource.dart

final Map<String, Map<String, dynamic>> _users = {
  'demo@fitness.com': {
    'password': 'demo123',
    'role': UserRole.free,
    'displayName': 'Mike Chen',
  },
  'admin@fitness.com': {
    'password': 'admin123',
    'role': UserRole.admin,
    'displayName': 'Alex Johnson',
  },
  'premium@fitness.com': {
    'password': 'premium123',
    'role': UserRole.premium,
    'displayName': 'Sarah Miller',
  },
};
```

---

## Security Talking Point

### 🔑 Key Statement:
> **"Authentication logic is isolated so switching from mock to Firebase requires NO UI changes."**

### How This Works - Dependency Injection:

```dart
// lib/injection_container.dart

// ═══════════════════════════════════════════════════════════════
// CURRENT: Using Mock (for demo)
sl.registerLazySingleton<FirebaseAuthDataSource>(
  () => MockAuthDataSourceImpl(),
);

// TO SWITCH TO FIREBASE: Change ONE line
// sl.registerLazySingleton<FirebaseAuthDataSource>(
//   () => FirebaseAuthDataSourceImpl(FirebaseAuth.instance),
// );
// ═══════════════════════════════════════════════════════════════

// Everything below stays EXACTLY the same!
sl.registerLazySingleton<AuthRepository>(
  () => AuthRepositoryImpl(sl()),
);
```

### Why This Matters:
- **UI doesn't know** if it's using Mock or Firebase
- **BLoC doesn't know** if it's using Mock or Firebase
- **Only injection_container.dart knows** - change ONE line to switch!

---

## (Health Logic Engineer)
— Profile, Onboarding & Health Calculations
---

## Your Responsibility

| Responsibility | Description |
|----------------|-------------|
| **User Personal Data** | Name, age, gender, weight, height |
| **Onboarding Flow** | First-time user setup wizard |
| **Health Metrics** | BMI, BMR, TDEE, Body Fat |
| **Calculations Correctness** | Accurate health formulas |

---

## Onboarding Flow Explanation

### Step-by-Step Flow:

```
1. Collect age, gender, height, weight
         ↓
2. Select fitness goal (Lose Weight / Gain Muscle / Maintain)
         ↓
3. Select activity level (Sedentary → Very Active)
         ↓
4. Calculate health metrics (BMI, BMR, TDEE)
         ↓
5. Save to UserDataStore
         ↓
6. Navigate to HomePage
```

### 🔑 Key Sentence:
> **"Onboarding converts raw user input into validated, calculated health data."**

### Code Location:

```dart
// lib/features/profile/presentation/pages/onboarding_page.dart

void _completeOnboarding() {
  // Step 1: Calculate BMI
  final heightInMeters = _height / 100;
  final bmi = _weight / (heightInMeters * heightInMeters);
  
  // Step 2: Calculate BMR (Mifflin-St Jeor)
  int bmr;
  if (_gender == Gender.male) {
    bmr = (10 * _weight + 6.25 * _height - 5 * _age + 5).round();
  } else {
    bmr = (10 * _weight + 6.25 * _height - 5 * _age - 161).round();
  }
  
  // Step 3: Calculate TDEE
  final tdee = (bmr * _activityLevel.factor).round();
  
  // Step 4: Calculate daily calorie target based on goal
  int dailyCalorieTarget;
  switch (_fitnessGoal) {
    case FitnessGoal.loseWeight:
      dailyCalorieTarget = tdee - 500;  // Deficit
    case FitnessGoal.gainMuscle:
      dailyCalorieTarget = tdee + 300;  // Surplus
    case FitnessGoal.maintain:
      dailyCalorieTarget = tdee;
  }
  
  // Step 5: Save to UserDataStore
  UserDataStore.createNewUser(email, profileData);
}
```

---

## Health Calculations (Doctor LOVES This!)

### 1. BMI (Body Mass Index)

#### Formula:
```
BMI = weight (kg) / height² (m)
```

#### Categories:
| BMI Range | Category | Color |
|-----------|----------|-------|
| < 18.5 | Underweight | Blue |
| 18.5 - 24.9 | Normal | Green |
| 25 - 29.9 | Overweight | Orange |
| ≥ 30 | Obese | Red |

#### Code:
```dart
// lib/features/health/presentation/pages/health_calculators_page.dart

double calculateBMI(double weight, double height) {
  final heightInMeters = height / 100;
  return weight / (heightInMeters * heightInMeters);
}

String getBMICategory(double bmi) {
  if (bmi < 18.5) return 'Underweight';
  if (bmi < 25) return 'Normal';
  if (bmi < 30) return 'Overweight';
  return 'Obese';
}
```

### 🎓 Doctor Trick Question:
**"Why is BMI not perfect?"**

### ✅ Answer:
> "BMI does not account for muscle mass, which is why we ALSO provide body fat estimation. A muscular person may have high BMI but low body fat."

---

### 2. BMR & TDEE

#### BMR (Basal Metabolic Rate):
> Energy your body needs at complete rest (just to stay alive)

#### TDEE (Total Daily Energy Expenditure):
> Real daily energy usage including activity

#### Formula (Mifflin-St Jeor Equation):

```
Male:   BMR = (10 × weight) + (6.25 × height) - (5 × age) + 5
Female: BMR = (10 × weight) + (6.25 × height) - (5 × age) - 161

TDEE = BMR × Activity Factor
```

#### Activity Factors:
| Level | Factor | Description |
|-------|--------|-------------|
| Sedentary | 1.2 | Little or no exercise |
| Light | 1.375 | Exercise 1-3 days/week |
| Moderate | 1.55 | Exercise 3-5 days/week |
| Active | 1.725 | Exercise 6-7 days/week |
| Very Active | 1.9 | Hard exercise daily |

#### Code:
```dart
// lib/core/entities/enums.dart

enum ActivityLevel {
  sedentary,
  light,
  moderate,
  active,
  veryActive;
  
  double get factor {
    switch (this) {
      case ActivityLevel.sedentary: return 1.2;
      case ActivityLevel.light: return 1.375;
      case ActivityLevel.moderate: return 1.55;
      case ActivityLevel.active: return 1.725;
      case ActivityLevel.veryActive: return 1.9;
    }
  }
}
```

### 🎓 Doctor Question:
**"Why Mifflin-St Jeor equation?"**

### ✅ Answer:
> "It is one of the most accurate equations for modern populations. Studies show it's more accurate than Harris-Benedict for today's lifestyles."

---

### 3. Body Fat Estimation (Navy Method)

#### Explanation:
> Uses body measurements (waist, neck, hip) instead of weight alone, making it more accurate than BMI.

#### Formula:
```
Male:   BF% = 86.010 × log10(waist - neck) - 70.041 × log10(height) + 36.76
Female: BF% = 163.205 × log10(waist + hip - neck) - 97.684 × log10(height) - 78.387
```

#### Code:
```dart
// lib/features/health/presentation/pages/health_calculators_page.dart

double calculateBodyFat(double waist, double neck, double height, 
                        double? hip, Gender gender) {
  if (gender == Gender.male) {
    return 86.010 * log10(waist - neck) - 70.041 * log10(height) + 36.76;
  } else {
    return 163.205 * log10(waist + hip! - neck) - 97.684 * log10(height) - 78.387;
  }
}
```

---

## Why Calculations Are in Domain Layer

| Reason | Explanation |
|--------|-------------|
| **Pure Logic** | No Flutter dependencies, just math |
| **Testable** | Can write unit tests easily |
| **UI Independent** | Same logic works on any platform |

### Code Structure:
```
lib/features/profile/domain/usecases/
├── calculate_bmi_usecase.dart      ← Pure calculation
├── calculate_bmr_usecase.dart      ← Pure calculation
└── calculate_health_metrics_usecase.dart
```

---

## UserDataStore Explanation

### 🎓 Doctor Question:
**"Why static storage?"**

### ✅ Answer:
> "For local mock state management and fast access without backend dependency. In production, this would be replaced with Firebase/Supabase."

### Code:
```dart
// lib/core/data/user_data_store.dart

class UserDataStore {
  // Static maps simulate database tables
  static final Map<String, UserProfileData> _userProfiles = {};
  static final Map<String, UserProgressData> _userProgress = {};
  static final Map<String, UserNutritionData> _userNutrition = {};
  
  // Current user tracking
  static String? _currentUserEmail;
  
  // CRUD operations
  static UserProfileData? getCurrentUserProfile() {
    if (_currentUserEmail == null) return null;
    return _userProfiles[_currentUserEmail];
  }
  
  static void updateUserProfile(String email, UserProfileData profile) {
    _userProfiles[email.toLowerCase()] = profile;
  }
}
```

---


## (Experience & Analytics Engineer)
 — UI/UX, Progress, Settings & Premium
---

## Your Responsibility

| Responsibility | Description |
|----------------|-------------|
| **User Experience** | Smooth navigation, animations, visual feedback |
| **Visual Progress** | Charts, statistics, achievements |
| **Theme System** | Light/Dark mode with persistence |
| **Premium UI** | Premium features and subscription pages |

---

## Progress Tracking

### What We Track:

| Metric | Description | Location |
|--------|-------------|----------|
| **Weight Progress** | Weekly weight changes with chart | ProgressPage |
| **Workout Consistency** | Days worked out this week | ProgressPage |
| **Monthly Stats** | Workouts & calories this month | ProgressPage |
| **Achievements** | Badges for milestones | ProgressPage |
| **Streak** | Consecutive workout days | ProfilePage & ProgressPage |

### 🔑 Key Statement:
> **"Visual feedback increases adherence and motivation."**

### Code - Progress Page Data Loading:

```dart
// lib/features/progress/presentation/pages/progress_page.dart

class _ProgressPageState extends State<ProgressPage> {
  @override
  void initState() {
    super.initState();
    // Listen for data changes - REACTIVE UPDATES!
    UserDataStore.addListener(_onDataChanged);
  }
  
  @override
  void dispose() {
    UserDataStore.removeListener(_onDataChanged);
    super.dispose();
  }
  
  void _onDataChanged() {
    if (mounted) {
      setState(() {});  // Refresh UI when data changes
    }
  }

  @override
  Widget build(BuildContext context) {
    // Get REAL user data
    final profile = UserDataStore.getCurrentUserProfile();
    final progress = UserDataStore.getCurrentUserProgress();
    
    // Use data in widgets...
  }
}
```

---

## Charts - Using fl_chart

### 🎓 Doctor Question:
**"Why fl_chart?"**

### ✅ Answer:
> "Efficient, customizable, and Flutter-native. It provides smooth animations and works well on all platforms."

### Code - Weight Chart Implementation:

```dart
// lib/features/progress/presentation/pages/progress_page.dart

Widget _buildWeightChart(UserProfileData? profile, UserProgressData? progress) {
  final currentWeight = profile?.weight ?? 75.0;
  final weights = progress?.recentWeights ?? [currentWeight];
  
  // Generate chart data from weight history
  final spots = <FlSpot>[];
  for (var i = 0; i < weights.length && i < 5; i++) {
    spots.add(FlSpot(i.toDouble(), weights[i]));
  }
  
  return SizedBox(
    height: 200,
    child: LineChart(
      LineChartData(
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            gradient: AppColors.primaryGradient,
            barWidth: 3,
            dotData: FlDotData(show: true),
            belowBarData: BarAreaData(
              show: true,
              gradient: LinearGradient(
                colors: [
                  AppColors.primaryStart.withOpacity(0.3),
                  AppColors.primaryStart.withOpacity(0.0),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
```

### Chart Features:
- **Curved lines** for smooth visualization
- **Gradient fill** below the line
- **Interactive dots** at data points
- **Responsive** to screen size

---

## Theme System

### How It Works:

```
┌─────────────────────────────────────────────────────────────────┐
│                      ThemeProvider                               │
│  ┌──────────────────────────────────────────────────────────┐   │
│  │  - Extends ChangeNotifier                                 │   │
│  │  - Stores ThemeMode (light/dark)                         │   │
│  │  - Persists to SharedPreferences                         │   │
│  │  - Notifies listeners on change                          │   │
│  └──────────────────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────────┐
│                         main.dart                                │
│  ┌──────────────────────────────────────────────────────────┐   │
│  │  ChangeNotifierProvider<ThemeProvider>                    │   │
│  │  MaterialApp(                                             │   │
│  │    themeMode: themeProvider.themeMode,                   │   │
│  │    theme: AppTheme.lightTheme,                           │   │
│  │    darkTheme: AppTheme.darkTheme,                        │   │
│  │  )                                                        │   │
│  └──────────────────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────────┘
```

### 🔑 Key Statement:
> **"Theme preference is stored locally and applied globally using Provider."**

### Code - ThemeProvider:

```dart
// lib/core/theme/theme_provider.dart

class ThemeProvider extends ChangeNotifier {
  static const String _themeKey = 'theme_mode';
  ThemeMode _themeMode = ThemeMode.dark;

  ThemeMode get themeMode => _themeMode;
  bool get isDarkMode => _themeMode == ThemeMode.dark;

  ThemeProvider() {
    _loadTheme();  // Load saved preference on startup
  }

  Future<void> _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final themeIndex = prefs.getInt(_themeKey) ?? 2; // Default to dark
    _themeMode = ThemeMode.values[themeIndex];
    notifyListeners();  // Update all listeners
  }

  Future<void> toggleTheme() async {
    if (_themeMode == ThemeMode.dark) {
      await setThemeMode(ThemeMode.light);
    } else {
      await setThemeMode(ThemeMode.dark);
    }
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    notifyListeners();  // Trigger UI rebuild
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_themeKey, mode.index);  // Persist choice
  }
}
```

### Why Provider for Theme?
| Reason | Explanation |
|--------|-------------|
| **Simple State** | Just one value (ThemeMode) |
| **Global Access** | Any widget can read/change theme |
| **Persistence** | Easy to save/load from SharedPreferences |
| **Reactive** | UI updates automatically on change |

---

## Premium Features

### 🔑 Key Statement:
> **"Premium features are gated at UI and logic levels to ensure fairness."**

### Feature Gating:

```dart
// UI Level - Show/Hide features
if (userRole == UserRole.premium || userRole == UserRole.admin) {
  _buildPremiumFeatures(),
}

// Logic Level - Prevent access
void accessPremiumFeature() {
  if (userRole == UserRole.free) {
    _showUpgradeDialog();
    return;
  }
  // Proceed with feature...
}
```

### Premium Features Include:
- Advanced analytics
- Custom workout plans
- Detailed nutrition tracking
- Priority support
- Ad-free experience

---

## Accessibility

### 🎓 Doctor Bonus Points:
> **"The app follows WCAG guidelines for accessibility and readability."**

### Accessibility Features:

| Feature | Implementation |
|---------|----------------|
| **Color Contrast** | High contrast ratios for text |
| **Touch Targets** | Minimum 48x48 dp for buttons |
| **Font Scaling** | Respects system font size |
| **Screen Reader** | Semantic labels on widgets |
| **Animations** | Can be reduced for motion sensitivity |

### Code Example:

```dart
// Semantic labels for screen readers
Semantics(
  label: 'Complete workout button',
  button: true,
  child: ElevatedButton(
    onPressed: _finishWorkout,
    child: Text('Complete Workout'),
  ),
)

// Respecting system font scale
Text(
  'Progress',
  style: Theme.of(context).textTheme.headlineMedium,
  // Uses MediaQuery.textScaleFactor automatically
)
```

---

## (Workout Systems Engineer)
— Training & Exercise System
---

## Your Responsibility

| Responsibility | Description |
|----------------|-------------|
| **Workout Plans** | Generate personalized training schedules |
| **Exercise Database** | 30+ exercises with GIFs and instructions |
| **Workout Tracking** | Track completed exercises and progress |
| **Calories Burned** | Calculate energy expenditure |

---

## Training Plan Logic

### How Plans Are Generated:

```
User Profile Data
       │
       ▼
┌──────────────────────────────────────────────────────────────┐
│                    Plan Generation Logic                      │
│  ┌────────────────────────────────────────────────────────┐  │
│  │  1. Check Fitness Goal (Lose Weight/Gain Muscle/etc)   │  │
│  │  2. Check Activity Level (Sedentary → Very Active)     │  │
│  │  3. Determine workout frequency (3-6 days/week)        │  │
│  │  4. Select appropriate exercises                        │  │
│  │  5. Set rest days strategically                        │  │
│  └────────────────────────────────────────────────────────┘  │
└──────────────────────────────────────────────────────────────┘
       │
       ▼
   Weekly Schedule
   (7 WorkoutDay objects)
```

### 🔑 Key Statement:
> **"Training plans adapt intensity and frequency to the user's goal."**

### Plan Adaptation by Goal:

| Fitness Goal | Workout Days | Focus | Rest Days |
|--------------|--------------|-------|-----------|
| **Lose Weight** | 5-6 days | Cardio + HIIT | 1-2 days |
| **Gain Muscle** | 4-5 days | Strength + Compound | 2-3 days |
| **Maintain** | 3-4 days | Balanced | 3-4 days |

### Code - Training Plan Cubit:

```dart
// lib/features/training/presentation/cubit/training_plan_cubit.dart

class TrainingPlanCubit extends Cubit<TrainingPlanState> {
  final GenerateTrainingPlanUseCase generatePlanUseCase;

  TrainingPlanCubit({required this.generatePlanUseCase}) 
      : super(TrainingPlanInitial());

  Future<void> loadCurrentPlan(String userId) async {
    emit(TrainingPlanLoading());
    
    // Get user profile for personalization
    final profile = UserDataStore.getCurrentUserProfile();
    
    // Generate plan based on user's goal and activity level
    final plan = await generatePlanUseCase.execute(
      fitnessGoal: profile?.fitnessGoal ?? FitnessGoal.maintain,
      activityLevel: profile?.activityLevel ?? ActivityLevel.moderate,
    );
    
    emit(TrainingPlanLoaded(plan));
  }
}
```

---

## Exercise Database

### 🔑 Key Statement:
> **"30+ exercises with GIF demonstrations, muscle group targeting, and difficulty levels."**

### Database Structure:

```dart
// lib/core/data/exercise_database.dart

class ExerciseData {
  final String name;           // Exercise name
  final String gifUrl;         // Animated demonstration
  final String videoUrl;       // YouTube tutorial link
  final List<String> muscleGroups;  // Targeted muscles
  final List<String> instructions;  // Step-by-step guide
  final String tips;           // Pro tips
  final String difficulty;     // Beginner/Intermediate/Advanced
  final int caloriesPerMinute; // Energy expenditure
}
```

### Exercise Categories:

| Category | Examples | Count |
|----------|----------|-------|
| **Strength** | Push-ups, Squats, Deadlifts | 10+ |
| **Cardio** | Jumping Jacks, High Knees, Burpees | 6+ |
| **Core** | Plank, Mountain Climbers | 4+ |
| **Compound** | Kettlebell Swings, Jump Squats | 5+ |

### Sample Exercise Entry:

```dart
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
```

### 🎓 Doctor Question:
**"Why GIFs?"**

### ✅ Answer:
> "Visual guidance improves exercise correctness and reduces injury risk. Users can see proper form in motion, which is more effective than static images."

---

## Calories Burned Logic

### 🔑 Key Statement:
> **"Calories burned contribute to progress and motivation metrics."**

### Calculation Method:

```dart
// lib/features/training/presentation/pages/training_plan_page.dart

// Calories calculation based on:
// 1. Exercise intensity (caloriesPerMinute from database)
// 2. Duration of exercise
// 3. Number of exercises completed

Widget _buildProgressCard(double progress, int completed, int total) {
  // ~15 calories per exercise (average)
  final estimatedCalories = completed * 15;
  
  // More accurate calculation using database:
  // int totalCalories = 0;
  // for (exercise in completedExercises) {
  //   totalCalories += exercise.caloriesPerMinute * exercise.duration;
  // }
}
```

### Calories Per Exercise Type:

| Exercise | Calories/Minute | 10 Min Total |
|----------|-----------------|--------------|
| Burpees | 12 | 120 cal |
| Jump Squats | 11 | 110 cal |
| Kettlebell Swings | 10 | 100 cal |
| Mountain Climbers | 10 | 100 cal |
| High Knees | 9 | 90 cal |
| Squats | 8 | 80 cal |
| Jumping Jacks | 8 | 80 cal |
| Push-ups | 7 | 70 cal |

### Workout Completion Flow:

```dart
void _finishWorkout(int totalExercises, int caloriesBurned) {
  // Update user stats in UserDataStore
  UserDataStore.completeWorkout(
    exercisesCompleted: _completedExercises.length,
    caloriesBurned: caloriesBurned,
  );
  
  // Show completion dialog with stats
  _showWorkoutCompletedDialog(caloriesBurned);
}
```

---

## State Management - Why Cubit?

### 🎓 Doctor Question:
**"Why Cubit for training and not BLoC?"**

### ✅ Answer:
> "Training plans follow a linear state flow without complex events. Cubit is simpler and sufficient."

### Comparison:

| Aspect | BLoC (Auth) | Cubit (Training) |
|--------|-------------|------------------|
| **Events** | Multiple (SignIn, SignUp, SignOut) | Single (LoadPlan) |
| **State Flow** | Complex transitions | Linear: Initial → Loading → Loaded |
| **Error Handling** | Multiple error types | Simple error state |
| **Code Complexity** | More boilerplate | Less boilerplate |

### Cubit State Flow:

```
TrainingPlanInitial
        │
        │ loadCurrentPlan()
        ▼
TrainingPlanLoading
        │
        │ plan generated
        ▼
TrainingPlanLoaded(plan)
```

### Code - Cubit States:

```dart
// lib/features/training/presentation/cubit/training_plan_cubit.dart

// STATES - Simple and linear
abstract class TrainingPlanState extends Equatable {}

class TrainingPlanInitial extends TrainingPlanState {}

class TrainingPlanLoading extends TrainingPlanState {}

class TrainingPlanLoaded extends TrainingPlanState {
  final WorkoutPlan plan;
  TrainingPlanLoaded(this.plan);
}

class TrainingPlanError extends TrainingPlanState {
  final String message;
  TrainingPlanError(this.message);
}

// CUBIT - No events needed, just methods
class TrainingPlanCubit extends Cubit<TrainingPlanState> {
  TrainingPlanCubit() : super(TrainingPlanInitial());

  Future<void> loadCurrentPlan(String userId) async {
    emit(TrainingPlanLoading());
    // ... generate plan ...
    emit(TrainingPlanLoaded(plan));
  }
}
```

---

# 📋 Summary - State Management Decision Guide

| Feature | State Manager | Reason |
|---------|---------------|--------|
| **Authentication** | BLoC | Multiple events, complex transitions |
| **Training Plans** | Cubit | Linear flow, simple state |
| **Progress** | StatefulWidget + Listener | Real-time updates, simple UI state |
| **Theme** | Provider | Global state, simple value |
| **Diet Plans** | Cubit | Linear flow, simple state |

---

# 🎯 Quick Reference for Doctor Questions

| Question | Answer |
|----------|--------|
| "Where is role logic enforced?" | At both state level (navigation) and UI level (feature visibility) |
| "Why BLoC for auth?" | Multiple events, strict state transitions, complex error handling |
| "Why Cubit for training?" | Linear state flow without complex events |
| "Why BMI is not perfect?" | Doesn't account for muscle mass, that's why we also provide body fat estimation |
| "Why Mifflin-St Jeor?" | Most accurate equation for modern populations |
| "Why static storage?" | For local mock state management and fast access without backend dependency |
| "Why GIFs?" | Visual guidance improves exercise correctness and reduces injury risk |
| "Why fl_chart?" | Efficient, customizable, and Flutter-native |

---

**Document Version:** 1.0  
**Last Updated:** December 2025  
**Team:** Adaptive Fitness Coach Development Team
