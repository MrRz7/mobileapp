# Adaptive Fitness Coach - Complete Documentation

> **Archived university notes.** These describe an earlier version and include
> planned features. For current setup, supported platforms and limitations,
> see the [README](README.md). Use only sample data when exploring the demo.

## Table of Contents
1. [Project Overview](#project-overview)
2. [Technology Stack](#technology-stack)
3. [Architecture](#architecture)
4. [Project Structure](#project-structure)
5. [Features](#features)
6. [User Roles & Accounts](#user-roles--accounts)
7. [Core Components](#core-components)
8. [Data Management](#data-management)
9. [UI/UX Design](#uiux-design)
10. [Health Calculations](#health-calculations)
11. [Food Database](#food-database)
12. [Exercise Database](#exercise-database)
13. [Running the App](#running-the-app)
14. [Testing](#testing)
15. [Future Enhancements](#future-enhancements)

---

## Project Overview

**Adaptive Fitness Coach** is a comprehensive, cross-platform fitness and nutrition application built with Flutter. It provides personalized workout plans, diet tracking, health calculators, and progress monitoring to help users achieve their fitness goals.

### Key Highlights
- **Cross-Platform**: Runs on Android, iOS, Web, and Desktop
- **Clean Architecture**: Follows SOLID principles with clear separation of concerns
- **Personalized Experience**: User-specific data, workout plans, and nutrition targets
- **Smart Food Recognition**: Auto-complete food search with 70+ foods and automatic nutrition calculation
- **Health Calculators**: BMI, Body Fat, Ideal Weight, and Calorie calculators
- **Dark/Light Mode**: Full theme support with persistent preferences
- **Mobile-First Design**: Responsive UI optimized for mobile devices

---

## Technology Stack

### Framework & Language
| Technology | Version | Purpose |
|------------|---------|---------|
| Flutter | 3.38.5 | Cross-platform UI framework |
| Dart | 3.10.4 | Programming language |

### State Management
| Package | Version | Purpose |
|---------|---------|---------|
| flutter_bloc | ^8.1.3 | BLoC pattern for complex state |
| provider | ^6.1.1 | Simple state management (theme) |
| equatable | ^2.0.5 | Value equality for state objects |

### Dependency Injection
| Package | Version | Purpose |
|---------|---------|---------|
| get_it | ^7.6.4 | Service locator |
| injectable | ^2.3.2 | Code generation for DI |

### Data & Storage
| Package | Version | Purpose |
|---------|---------|---------|
| shared_preferences | ^2.2.2 | Key-value storage |
| hive | ^2.2.3 | NoSQL local database |
| hive_flutter | ^1.1.0 | Hive Flutter integration |
| dartz | ^0.10.1 | Functional programming (Either type) |

### UI Components
| Package | Version | Purpose |
|---------|---------|---------|
| fl_chart | ^0.66.0 | Charts and graphs |
| google_fonts | ^6.1.0 | Custom typography |
| cached_network_image | ^3.3.1 | Image caching |
| flutter_animate | ^4.3.0 | Animations |
| percent_indicator | ^4.2.3 | Progress indicators |
| iconsax | ^0.0.8 | Icon pack |
| shimmer | ^3.0.0 | Loading effects |
| lottie | ^3.1.0 | Lottie animations |

### Utilities
| Package | Version | Purpose |
|---------|---------|---------|
| uuid | ^4.2.2 | Unique ID generation |
| intl | ^0.18.1 | Internationalization |
| url_launcher | ^6.2.2 | Opening URLs |
| image_picker | ^1.0.7 | Photo selection |
| share_plus | ^12.0.1 | Content sharing |

---

## Architecture

The application follows **Clean Architecture** with three main layers:

```
┌─────────────────────────────────────────────────────────────┐
│                    PRESENTATION LAYER                        │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────────────┐  │
│  │   Pages     │  │   Widgets   │  │   BLoC / Cubit      │  │
│  │  (UI Views) │  │ (Reusable)  │  │ (State Management)  │  │
│  └─────────────┘  └─────────────┘  └─────────────────────┘  │
└─────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────┐
│                      DOMAIN LAYER                            │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────────────┐  │
│  │  Entities   │  │  Use Cases  │  │  Repository         │  │
│  │  (Models)   │  │  (Business) │  │  (Interfaces)       │  │
│  └─────────────┘  └─────────────┘  └─────────────────────┘  │
└─────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────┐
│                       DATA LAYER                             │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────────────┐  │
│  │    DTOs     │  │ Repository  │  │   Data Sources      │  │
│  │  (Transfer) │  │   (Impl)    │  │  (Mock/Firebase)    │  │
│  └─────────────┘  └─────────────┘  └─────────────────────┘  │
└─────────────────────────────────────────────────────────────┘
```

### Layer Responsibilities

**Presentation Layer**
- UI components (Pages, Widgets)
- State management (BLoC/Cubit)
- User interaction handling
- Navigation

**Domain Layer**
- Business logic (Use Cases)
- Entity definitions
- Repository interfaces
- Pure Dart code (no Flutter dependencies)

**Data Layer**
- Data transfer objects (DTOs)
- Repository implementations
- Data sources (API, Local, Mock)
- Data mapping

---

## Project Structure

```
adaptive_fitness_coach/
├── lib/
│   ├── main.dart                    # App entry point
│   ├── injection_container.dart     # Dependency injection setup
│   │
│   ├── core/                        # Shared code
│   │   ├── constants/
│   │   │   └── app_constants.dart   # App-wide constants
│   │   ├── data/
│   │   │   ├── exercise_database.dart   # 30+ exercises with GIFs
│   │   │   ├── food_database.dart       # 70+ foods with nutrition
│   │   │   ├── meal_database.dart       # Pre-made meal plans
│   │   │   ├── user_data_store.dart     # User data management
│   │   │   └── custom_meal_data.dart    # Custom meal storage
│   │   ├── entities/
│   │   │   ├── enums.dart           # App enumerations
│   │   │   ├── user_role.dart       # User role definitions
│   │   │   └── date_range.dart      # Date utilities
│   │   ├── error/
│   │   │   └── failures.dart        # Error handling
│   │   ├── theme/
│   │   │   ├── app_theme.dart       # Theme definitions
│   │   │   └── theme_provider.dart  # Theme state management
│   │   └── widgets/
│   │       ├── glass_card.dart      # Glassmorphism card
│   │       ├── gradient_button.dart # Gradient buttons
│   │       ├── app_logo.dart        # App logo widget
│   │       └── exercise_card.dart   # Exercise display card
│   │
│   └── features/                    # Feature modules
│       ├── auth/                    # Authentication
│       │   ├── data/
│       │   │   ├── datasources/
│       │   │   │   ├── firebase_auth_datasource.dart
│       │   │   │   └── mock_auth_datasource.dart
│       │   │   └── repositories/
│       │   │       └── auth_repository_impl.dart
│       │   ├── domain/
│       │   │   ├── entities/
│       │   │   ├── repositories/
│       │   │   │   └── auth_repository.dart
│       │   │   └── usecases/
│       │   │       ├── sign_in_usecase.dart
│       │   │       ├── sign_up_usecase.dart
│       │   │       └── sign_out_usecase.dart
│       │   └── presentation/
│       │       ├── bloc/
│       │       │   └── auth_bloc.dart
│       │       └── pages/
│       │           ├── sign_in_page.dart
│       │           └── sign_up_page.dart
│       │
│       ├── profile/                 # User profile
│       │   ├── data/
│       │   ├── domain/
│       │   └── presentation/
│       │       ├── cubit/
│       │       │   └── profile_cubit.dart
│       │       └── pages/
│       │           ├── home_page.dart
│       │           ├── profile_page.dart
│       │           └── onboarding_page.dart
│       │
│       ├── training/                # Workout plans
│       │   ├── data/
│       │   ├── domain/
│       │   └── presentation/
│       │       ├── cubit/
│       │       │   └── training_plan_cubit.dart
│       │       └── pages/
│       │           └── training_plan_page.dart
│       │
│       ├── diet/                    # Nutrition tracking
│       │   ├── data/
│       │   ├── domain/
│       │   └── presentation/
│       │       ├── cubit/
│       │       │   └── diet_plan_cubit.dart
│       │       └── pages/
│       │           ├── diet_plan_page.dart
│       │           ├── create_meal_page.dart
│       │           └── food_search_page.dart
│       │
│       ├── progress/                # Progress tracking
│       │   ├── data/
│       │   ├── domain/
│       │   └── presentation/
│       │       ├── cubit/
│       │       │   └── progress_cubit.dart
│       │       └── pages/
│       │           └── progress_page.dart
│       │
│       ├── health/                  # Health calculators
│       │   └── presentation/
│       │       └── pages/
│       │           └── health_calculators_page.dart
│       │
│       ├── settings/                # App settings
│       │   └── presentation/
│       │       └── pages/
│       │           └── settings_page.dart
│       │
│       ├── notifications/           # Notifications
│       │   └── presentation/
│       │       └── pages/
│       │           └── notifications_page.dart
│       │
│       ├── admin/                   # Admin panel
│       │   └── presentation/
│       │       └── pages/
│       │           └── admin_panel_page.dart
│       │
│       └── subscription/            # Premium features
│           └── presentation/
│               └── pages/
│                   └── premium_page.dart
│
├── test/                            # Unit tests
│   ├── domain/
│   │   ├── entities/
│   │   └── usecases/
│   └── widget_test.dart
│
├── android/                         # Android platform
├── ios/                             # iOS platform
├── web/                             # Web platform
├── pubspec.yaml                     # Dependencies
└── README.md                        # Project readme
```

---

## Features

### 1. Authentication
- Email/password sign in
- New user registration
- Demo accounts for testing
- Secure session management

### 2. Onboarding
- Personal information collection
- Fitness goal selection
- Activity level assessment
- BMI/BMR calculation

### 3. Home Dashboard
- Daily summary cards
- Quick stats overview
- Navigation to all features
- Motivational quotes

### 4. Training Plans
- Personalized workout schedules
- Exercise library with GIF demonstrations
- Workout completion tracking
- Calories burned calculation
- Weekly calendar view
- Rest day management

### 5. Diet & Nutrition
- Daily meal planning
- Macro tracking (Protein, Carbs, Fats)
- Calorie monitoring
- Smart food search (70+ foods)
- Custom meal creation
- Automatic nutrition calculation
- Health ratings for foods

### 6. Progress Tracking
- Weight history charts
- Workout consistency graphs
- Weekly/monthly statistics
- Goal progress visualization
- Achievement tracking

### 7. Health Calculators
- **BMI Calculator**: Body Mass Index with category
- **Body Fat Estimator**: Using Navy method
- **Ideal Weight Range**: Based on height
- **Calorie Calculator**: BMR and TDEE

### 8. Settings
- Profile editing
- Body metrics update
- Notification preferences
- Dark/Light mode toggle
- Unit preferences (kg/lbs, cm/ft)

### 9. Notifications
- Workout reminders
- Meal reminders
- Progress updates
- Motivational messages

### 10. Premium Features
- Advanced analytics
- Custom workout plans
- Priority support
- Ad-free experience

### 11. Admin Panel
- User management
- System statistics
- Content management
- Analytics dashboard

---

## User Roles & Accounts

### Role Hierarchy

| Role | Access Level | Features |
|------|--------------|----------|
| **Admin** | Full | All features + Admin Panel |
| **Premium** | Enhanced | All features + Premium content |
| **Free** | Basic | Core features with limitations |

### Demo Accounts

| Email | Password | Role | Description |
|-------|----------|------|-------------|
| `admin@fitness.com` | `admin123` | Admin | Full access, experienced user |
| `premium@fitness.com` | `premium123` | Premium | Weight loss focused |
| `demo@fitness.com` | `demo123` | Free | Muscle building beginner |
| `test@test.com` | `test123` | Free | New user |

### User Profile Data

Each user has:
- **Personal Info**: Name, age, gender, photo
- **Body Metrics**: Weight, height, BMI, BMR, TDEE
- **Goals**: Fitness goal, activity level, calorie target
- **Progress**: Workouts completed, calories burned, streak
- **History**: Weight history, workout history

---

## Core Components

### Enumerations

```dart
// Gender options
enum Gender { male, female, other }

// Fitness goals
enum FitnessGoal { loseWeight, gainMuscle, maintain }

// Activity levels (with TDEE multipliers)
enum ActivityLevel {
  sedentary,    // 1.2
  light,        // 1.375
  moderate,     // 1.55
  active,       // 1.725
  veryActive    // 1.9
}

// BMI categories
enum BmiCategory { underweight, normal, overweight, obese }

// Workout types
enum WorkoutType { cardio, strength, mixed }

// Meal types
enum MealType { breakfast, lunch, dinner, snack }

// User roles
enum UserRole { free, premium, admin }
```

### State Management

**BLoC Pattern** (for complex features):
- `AuthBloc` - Authentication state
- `ProfileCubit` - User profile state
- `TrainingPlanCubit` - Workout plan state
- `DietPlanCubit` - Diet plan state
- `ProgressCubit` - Progress tracking state

**Provider** (for simple state):
- `ThemeProvider` - Dark/Light mode

### Dependency Injection

Using `get_it` service locator:

```dart
// Registration
sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl()));
sl.registerFactory(() => AuthBloc(signInUseCase: sl(), ...));

// Usage
final authBloc = sl<AuthBloc>();
```

---

## Data Management

### UserDataStore

Centralized data management for all user-specific information:

```dart
class UserDataStore {
  // User profiles with all personal data
  static Map<String, UserProfileData> _userProfiles;
  
  // Progress tracking data
  static Map<String, UserProgressData> _userProgress;
  
  // Nutrition data
  static Map<String, UserNutritionData> _userNutrition;
  
  // Workout plans
  static Map<String, UserWorkoutData> _userWorkouts;
  
  // Methods
  static void setCurrentUser(String email);
  static UserProfileData? getCurrentUserProfile();
  static void updateUserProfile(String email, UserProfileData profile);
  static void completeWorkout({int exercisesCompleted, int caloriesBurned});
}
```

### Data Classes

```dart
// User Profile
class UserProfileData {
  String email, displayName;
  UserRole role;
  int age;
  Gender gender;
  double weight, height, bmi;
  int bmr, tdee, dailyCalorieTarget;
  FitnessGoal fitnessGoal;
  ActivityLevel activityLevel;
  int workoutsCompleted, totalCaloriesBurned, currentStreak;
  List<double> weightHistory;
}

// Progress Data
class UserProgressData {
  int workoutsThisWeek, workoutsThisMonth;
  int caloriesBurnedThisWeek, caloriesBurnedThisMonth;
  int consistencyPercent;
  List<bool> weeklyWorkoutDays;
  List<double> recentWeights;
  double weightChange;
}

// Nutrition Data
class UserNutritionData {
  int dailyCalorieTarget, caloriesConsumedToday;
  int proteinTarget, proteinConsumed;
  int carbsTarget, carbsConsumed;
  int fatsTarget, fatsConsumed;
}
```

---

## UI/UX Design

### Theme System

**Dark Theme** (Default):
- Background: `#0D0D0D`
- Card: `#1A1A2E`
- Primary: `#667EEA` → `#764BA2` (gradient)
- Accent: `#00D9FF`

**Light Theme**:
- Background: `#F8F9FE`
- Card: `#FFFFFF`
- Primary: Same gradient
- Text: `#1A1A2E`

### Color Palette

```dart
// Primary gradient
primaryStart: Color(0xFF667EEA)
primaryEnd: Color(0xFF764BA2)

// Accent colors
accent: Color(0xFF00D9FF)      // Cyan
accentGreen: Color(0xFF00E676) // Success
accentOrange: Color(0xFFFF9100) // Warning
accentPink: Color(0xFFFF4081)  // Highlight
```

### Typography

Using **Google Fonts - Poppins**:
- Display: 32px Bold
- Headline: 24-28px SemiBold
- Title: 16-20px SemiBold
- Body: 14-16px Regular
- Label: 12-14px Medium

### Components

**GlassCard**: Glassmorphism effect card
```dart
GlassCard(
  child: YourContent(),
  gradient: AppColors.cardGradient,
  borderRadius: 20,
)
```

**GradientButton**: Primary action button
```dart
GradientButton(
  text: 'Get Started',
  icon: Iconsax.arrow_right,
  onPressed: () {},
)
```

**StatCard**: Statistics display
```dart
StatCard(
  title: 'Workouts',
  value: '24',
  icon: Iconsax.activity,
  gradient: AppColors.primaryGradient,
)
```

---

## Health Calculations

### BMI (Body Mass Index)

```dart
BMI = weight (kg) / height² (m)

Categories:
- Underweight: < 18.5
- Normal: 18.5 - 24.9
- Overweight: 25 - 29.9
- Obese: ≥ 30
```

### BMR (Basal Metabolic Rate)

Using **Mifflin-St Jeor Equation**:

```dart
// Male
BMR = (10 × weight) + (6.25 × height) - (5 × age) + 5

// Female
BMR = (10 × weight) + (6.25 × height) - (5 × age) - 161
```

### TDEE (Total Daily Energy Expenditure)

```dart
TDEE = BMR × Activity Factor

Activity Factors:
- Sedentary: 1.2
- Light: 1.375
- Moderate: 1.55
- Active: 1.725
- Very Active: 1.9
```

### Daily Calorie Target

```dart
// Based on goal
Lose Weight: TDEE - 500 calories
Maintain: TDEE
Gain Muscle: TDEE + 300 calories
```

### Body Fat Estimation (Navy Method)

```dart
// Male
BF% = 86.010 × log10(waist - neck) - 70.041 × log10(height) + 36.76

// Female
BF% = 163.205 × log10(waist + hip - neck) - 97.684 × log10(height) - 78.387
```

### Ideal Weight Range

```dart
// Using BMI range 18.5 - 24.9
Min Weight = 18.5 × height² (m)
Max Weight = 24.9 × height² (m)
```

---

## Food Database

### Overview
- **70+ foods** across 10 categories
- Complete nutrition data per 100g serving
- Health ratings (1-10 scale)
- Ingredients list
- Preparation instructions

### Categories

| Category | Examples | Count |
|----------|----------|-------|
| Fast Food | Pizza, Burger, Fries | 8 |
| Sweets | Chocolate, Ice Cream, Cake | 8 |
| Proteins | Chicken, Beef, Fish, Eggs | 10 |
| Grains | Rice, Bread, Oatmeal, Pasta | 8 |
| Fruits | Apple, Banana, Orange | 8 |
| Vegetables | Broccoli, Spinach, Carrot | 8 |
| Beverages | Coffee, Orange Juice, Soda | 6 |
| Dairy | Milk, Cheese, Yogurt | 6 |
| Nuts & Seeds | Almonds, Peanuts, Chia | 5 |
| Condiments | Ketchup, Mayonnaise, Honey | 5 |

### Food Data Structure

```dart
class FoodItem {
  String name;
  String category;
  int calories;           // per 100g
  double protein;         // grams
  double carbs;           // grams
  double fats;            // grams
  double fiber;           // grams
  double sugar;           // grams
  int sodium;             // mg
  List<String> ingredients;
  int healthRating;       // 1-10
  bool isHealthy;
  String healthNote;
  String howToMake;
}
```

### Example Food Entry

```dart
FoodItem(
  name: 'Grilled Chicken Breast',
  category: 'Proteins',
  calories: 165,
  protein: 31.0,
  carbs: 0.0,
  fats: 3.6,
  fiber: 0.0,
  sugar: 0.0,
  sodium: 74,
  ingredients: ['Chicken breast', 'Olive oil', 'Salt', 'Pepper', 'Herbs'],
  healthRating: 9,
  isHealthy: true,
  healthNote: 'Excellent lean protein source',
  howToMake: 'Season chicken, grill 6-7 min per side until 165°F internal',
)
```

---

## Exercise Database

### Overview
- **30+ exercises** with detailed information
- Animated GIF demonstrations
- Muscle group targeting
- Difficulty levels
- Calorie burn estimates

### Exercise Categories

| Category | Exercises |
|----------|-----------|
| Chest | Push-ups, Bench Press, Chest Fly |
| Back | Pull-ups, Rows, Lat Pulldown |
| Shoulders | Shoulder Press, Lateral Raises |
| Arms | Bicep Curls, Tricep Dips |
| Legs | Squats, Lunges, Leg Press |
| Core | Plank, Crunches, Russian Twist |
| Cardio | Jumping Jacks, Burpees, Mountain Climbers |
| Full Body | Deadlift, Clean & Press |

### Exercise Data Structure

```dart
class Exercise {
  String id;
  String name;
  String description;
  String muscleGroup;
  String difficulty;      // Beginner, Intermediate, Advanced
  String gifUrl;          // Animated demonstration
  int caloriesPerMinute;
  List<String> equipment;
  List<String> instructions;
  List<String> tips;
}
```

---

## Running the App

### Prerequisites

1. **Flutter SDK** (3.0.0 or higher)
2. **Dart SDK** (included with Flutter)
3. **Android Studio** or **VS Code** with Flutter extensions
4. **Android Emulator** or physical device

### Installation

```bash
# Clone or navigate to project
cd adaptive_fitness_coach

# Get dependencies
flutter pub get

# Run on Chrome (Web)
flutter run -d chrome

# Run on Android Emulator
flutter emulators --launch <emulator_id>
flutter run -d emulator-5554

# Run on physical Android device
flutter run -d <device_id>

# Build APK
flutter build apk --release

# Build iOS (macOS only)
flutter build ios --release
```

### Available Commands

```bash
# List devices
flutter devices

# List emulators
flutter emulators

# Hot reload (while running)
r

# Hot restart
R

# Quit
q
```

---

## Testing

### Test Structure

```
test/
├── domain/
│   ├── entities/
│   │   └── entity_serialization_test.dart
│   └── usecases/
│       ├── calculate_bmi_test.dart
│       ├── calculate_calories_test.dart
│       ├── diet_plan_test.dart
│       ├── profile_validation_test.dart
│       ├── progress_tracking_test.dart
│       └── training_plan_test.dart
└── widget_test.dart
```

### Running Tests

```bash
# Run all tests
flutter test

# Run specific test file
flutter test test/domain/usecases/calculate_bmi_test.dart

# Run with coverage
flutter test --coverage
```

### Test Categories

1. **Unit Tests**: Business logic, calculations
2. **Widget Tests**: UI component behavior
3. **Integration Tests**: Feature workflows

---

## Future Enhancements

### Planned Features

1. **Firebase Integration**
   - Real-time data sync
   - Cloud storage
   - Push notifications

2. **Social Features**
   - Friend challenges
   - Leaderboards
   - Workout sharing

3. **AI Integration**
   - Smart workout recommendations
   - Meal suggestions based on preferences
   - Progress predictions

4. **Wearable Integration**
   - Apple Watch support
   - Fitbit sync
   - Heart rate monitoring

5. **Advanced Analytics**
   - Detailed progress reports
   - Performance trends
   - Goal predictions

6. **Gamification**
   - Achievement badges
   - Daily challenges
   - Streak rewards

7. **Offline Mode**
   - Full offline functionality
   - Background sync
   - Cached workouts

---

## Support

For issues or questions:
- Check the documentation
- Review the code comments
- Test with demo accounts first

---

**Version**: 1.0.0  
**Last Updated**: December 2024  
**Platform**: Flutter (Android, iOS, Web, Desktop)


---

## Appendix A: Complete API Reference

### AuthBloc Events & States

```dart
// Events
abstract class AuthEvent {}
class SignInRequested extends AuthEvent {
  final String email;
  final String password;
}
class SignUpRequested extends AuthEvent {
  final String email;
  final String password;
}
class SignOutRequested extends AuthEvent {}

// States
abstract class AuthState {}
class AuthInitial extends AuthState {}
class AuthLoading extends AuthState {}
class Authenticated extends AuthState {
  final String userId;
  final String email;
}
class Unauthenticated extends AuthState {}
class AuthError extends AuthState {
  final String message;
}
```

### ProfileCubit States

```dart
abstract class ProfileState {}
class ProfileInitial extends ProfileState {}
class ProfileLoading extends ProfileState {}
class ProfileLoaded extends ProfileState {
  final UserProfile profile;
}
class ProfileError extends ProfileState {
  final String message;
}
```

### Use Cases

```dart
// Authentication
class SignInUseCase {
  Future<Either<Failure, User>> call(SignInParams params);
}

class SignUpUseCase {
  Future<Either<Failure, User>> call(SignUpParams params);
}

// Profile
class CalculateHealthMetricsUseCase {
  HealthMetrics call(CalculateHealthMetricsParams params);
}

// Training
class GenerateTrainingPlanUseCase {
  Future<Either<Failure, WorkoutPlan>> call(GeneratePlanParams params);
}

// Diet
class GenerateDietPlanUseCase {
  Future<Either<Failure, DietPlan>> call(GenerateDietParams params);
}

// Progress
class LogWorkoutCompletionUseCase {
  Future<Either<Failure, void>> call(LogWorkoutParams params);
}
```

---

## Appendix B: Screen Navigation Flow

```
┌─────────────────┐
│   Sign In Page  │
└────────┬────────┘
         │
         ├──────────────────────────────┐
         │                              │
         ▼                              ▼
┌─────────────────┐           ┌─────────────────┐
│  Sign Up Page   │           │ Onboarding Page │ (new users)
└─────────────────┘           └────────┬────────┘
                                       │
                                       ▼
                              ┌─────────────────┐
                              │    Home Page    │
                              └────────┬────────┘
                                       │
         ┌─────────────┬───────────────┼───────────────┬─────────────┐
         │             │               │               │             │
         ▼             ▼               ▼               ▼             ▼
┌─────────────┐ ┌─────────────┐ ┌─────────────┐ ┌─────────────┐ ┌─────────────┐
│  Training   │ │    Diet     │ │  Progress   │ │   Profile   │ │  Settings   │
│    Page     │ │    Page     │ │    Page     │ │    Page     │ │    Page     │
└──────┬──────┘ └──────┬──────┘ └─────────────┘ └──────┬──────┘ └─────────────┘
       │               │                               │
       │               ├───────────────┐               │
       │               │               │               │
       ▼               ▼               ▼               ▼
┌─────────────┐ ┌─────────────┐ ┌─────────────┐ ┌─────────────┐
│  Workout    │ │ Create Meal │ │ Food Search │ │   Health    │
│  Details    │ │    Page     │ │    Page     │ │ Calculators │
└─────────────┘ └─────────────┘ └─────────────┘ └─────────────┘

Additional Pages (from Home):
┌─────────────┐ ┌─────────────┐ ┌─────────────┐
│Notifications│ │   Premium   │ │ Admin Panel │
│    Page     │ │    Page     │ │   (Admin)   │
└─────────────┘ └─────────────┘ └─────────────┘
```

---

## Appendix C: Database Schemas

### User Profile Schema

| Field | Type | Description |
|-------|------|-------------|
| email | String | Primary key, user email |
| displayName | String | User's display name |
| role | UserRole | free, premium, admin |
| photoUrl | String? | Profile photo URL |
| age | int | User's age |
| gender | Gender | male, female, other |
| weight | double | Weight in kg |
| height | double | Height in cm |
| fitnessGoal | FitnessGoal | loseWeight, gainMuscle, maintain |
| activityLevel | ActivityLevel | sedentary to veryActive |
| workoutsCompleted | int | Total workouts done |
| totalCaloriesBurned | int | Lifetime calories burned |
| currentStreak | int | Current workout streak |
| memberSince | DateTime | Registration date |
| bmi | double | Calculated BMI |
| bmr | int | Basal Metabolic Rate |
| tdee | int | Total Daily Energy Expenditure |
| dailyCalorieTarget | int | Daily calorie goal |
| weightHistory | List<double> | Last 5 weight entries |

### Workout Plan Schema

| Field | Type | Description |
|-------|------|-------------|
| planName | String | Name of the plan |
| planDescription | String | Plan description |
| estimatedCaloriesPerWorkout | int | Calories per session |
| workoutDurationMinutes | int | Duration per session |
| weeklyPlan | List<DayWorkout> | 7-day workout schedule |

### Day Workout Schema

| Field | Type | Description |
|-------|------|-------------|
| dayName | String | Monday, Tuesday, etc. |
| isRestDay | bool | Whether it's a rest day |
| focusArea | String? | Muscle group focus |
| exercises | List<WorkoutExercise> | Exercises for the day |

### Food Item Schema

| Field | Type | Description |
|-------|------|-------------|
| name | String | Food name |
| category | String | Food category |
| calories | int | Calories per 100g |
| protein | double | Protein in grams |
| carbs | double | Carbohydrates in grams |
| fats | double | Fats in grams |
| fiber | double | Fiber in grams |
| sugar | double | Sugar in grams |
| sodium | int | Sodium in mg |
| ingredients | List<String> | Ingredient list |
| healthRating | int | 1-10 health score |
| isHealthy | bool | Healthy flag |
| healthNote | String | Health information |
| howToMake | String | Preparation instructions |

---

## Appendix D: Keyboard Shortcuts & Gestures

### Navigation
- **Swipe Left/Right**: Navigate between tabs (Home)
- **Pull Down**: Refresh data
- **Tap Card**: View details

### Forms
- **Tab**: Move to next field
- **Enter**: Submit form
- **Escape**: Close modal

### Workout Page
- **Tap Exercise**: View details
- **Long Press**: Mark as complete
- **Swipe**: Navigate days

---

## Appendix E: Error Codes

| Code | Message | Solution |
|------|---------|----------|
| AUTH_001 | Invalid credentials | Check email/password |
| AUTH_002 | User not found | Register new account |
| AUTH_003 | Email already exists | Use different email |
| PROFILE_001 | Profile not found | Complete onboarding |
| NETWORK_001 | No connection | Check internet |
| DATA_001 | Invalid data format | Contact support |

---

## Appendix F: Performance Optimizations

### Image Caching
- Using `cached_network_image` for all network images
- Placeholder shimmer effects during loading
- Error fallback widgets

### State Management
- Lazy loading of BLoCs/Cubits
- Efficient rebuilds with `BlocBuilder`
- Selective state updates

### Memory Management
- Disposing controllers in `dispose()`
- Using `const` constructors where possible
- Avoiding unnecessary rebuilds

### Build Optimizations
- Tree shaking enabled
- Code splitting for web
- Release mode optimizations

---

## Appendix G: Localization (Future)

Prepared for internationalization:

```dart
// Supported locales (planned)
const supportedLocales = [
  Locale('en', 'US'), // English
  Locale('es', 'ES'), // Spanish
  Locale('fr', 'FR'), // French
  Locale('de', 'DE'), // German
  Locale('ar', 'SA'), // Arabic
];
```

---

## Appendix H: Accessibility Features

- **Semantic Labels**: All interactive elements have labels
- **Color Contrast**: WCAG 2.1 AA compliant
- **Touch Targets**: Minimum 48x48dp
- **Screen Reader**: Compatible with TalkBack/VoiceOver
- **Text Scaling**: Supports system text size preferences

---

*End of Documentation*
