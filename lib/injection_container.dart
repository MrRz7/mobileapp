import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// Core
import 'core/config/supabase_config.dart';

// Features - Auth
import 'features/auth/data/datasources/firebase_auth_datasource.dart';
import 'features/auth/data/datasources/mock_auth_datasource.dart';
import 'features/auth/data/datasources/supabase_auth_datasource.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/domain/usecases/sign_in_usecase.dart';
import 'features/auth/domain/usecases/sign_up_usecase.dart';
import 'features/auth/domain/usecases/sign_out_usecase.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';

// Features - Profile
import 'features/profile/data/repositories/mock_user_repository.dart';
import 'features/profile/domain/repositories/user_repository.dart';
import 'features/profile/domain/usecases/save_user_profile_usecase.dart';
import 'features/profile/domain/usecases/get_user_profile_usecase.dart';
import 'features/profile/domain/usecases/calculate_health_metrics_usecase.dart';
import 'features/profile/presentation/cubit/profile_cubit.dart';

// Features - Training
import 'features/training/data/repositories/mock_workout_plan_repository.dart';
import 'features/training/domain/repositories/workout_plan_repository.dart';
import 'features/training/domain/usecases/generate_training_plan_usecase.dart';
import 'features/training/domain/usecases/get_current_training_plan_usecase.dart';
import 'features/training/presentation/cubit/training_plan_cubit.dart';

// Features - Diet
import 'features/diet/data/repositories/mock_diet_plan_repository.dart';
import 'features/diet/domain/repositories/diet_plan_repository.dart';
import 'features/diet/domain/usecases/generate_diet_plan_usecase.dart';
import 'features/diet/domain/usecases/get_current_diet_plan_usecase.dart';
import 'features/diet/presentation/cubit/diet_plan_cubit.dart';

// Features - Progress
import 'features/progress/data/repositories/mock_progress_repository.dart';
import 'features/progress/domain/repositories/progress_repository.dart';
import 'features/progress/domain/usecases/log_workout_completion_usecase.dart';
import 'features/progress/domain/usecases/log_weight_usecase.dart';
import 'features/progress/domain/usecases/get_progress_summary_usecase.dart';
import 'features/progress/presentation/cubit/progress_cubit.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // ═══════════════════════════════════════════════════════════════
  // DATA SOURCES - Supabase or Mock based on configuration
  // ═══════════════════════════════════════════════════════════════
  
  if (SupabaseConfig.isConfigured) {
    // USE REAL SUPABASE - Users saved to cloud database!
    sl.registerLazySingleton<FirebaseAuthDataSource>(
      () => SupabaseAuthDataSourceImpl(Supabase.instance.client),
    );
  } else {
    // USE MOCK - For demo without Supabase setup
    sl.registerLazySingleton<FirebaseAuthDataSource>(
      () => MockAuthDataSourceImpl(),
    );
  }

  // Repositories - Using Mock implementations for non-auth features
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<UserRepository>(
    () => MockUserRepository(),
  );
  sl.registerLazySingleton<WorkoutPlanRepository>(
    () => MockWorkoutPlanRepository(),
  );
  sl.registerLazySingleton<DietPlanRepository>(
    () => MockDietPlanRepository(),
  );
  sl.registerLazySingleton<ProgressRepository>(
    () => MockProgressRepository(),
  );

  // Use Cases - Auth
  sl.registerLazySingleton(() => SignInUseCase(sl()));
  sl.registerLazySingleton(() => SignUpUseCase(sl()));
  sl.registerLazySingleton(() => SignOutUseCase(sl()));

  // Use Cases - Profile
  sl.registerLazySingleton(() => SaveUserProfileUseCase(sl()));
  sl.registerLazySingleton(() => GetUserProfileUseCase(sl()));
  sl.registerLazySingleton(() => CalculateHealthMetricsUseCase());

  // Use Cases - Training
  sl.registerLazySingleton(() => GenerateTrainingPlanUseCase(sl()));
  sl.registerLazySingleton(() => GetCurrentTrainingPlanUseCase(sl()));

  // Use Cases - Diet
  sl.registerLazySingleton(() => GenerateDietPlanUseCase(sl()));
  sl.registerLazySingleton(() => GetCurrentDietPlanUseCase(sl()));

  // Use Cases - Progress
  sl.registerLazySingleton(() => LogWorkoutCompletionUseCase(sl()));
  sl.registerLazySingleton(() => LogWeightUseCase(sl()));
  sl.registerLazySingleton(() => GetProgressSummaryUseCase(sl()));

  // BLoCs / Cubits
  sl.registerFactory(() => AuthBloc(
    signInUseCase: sl(),
    signUpUseCase: sl(),
    signOutUseCase: sl(),
  ));
  sl.registerFactory(() => ProfileCubit(
    saveUserProfileUseCase: sl(),
    getUserProfileUseCase: sl(),
    calculateHealthMetricsUseCase: sl(),
  ));
  sl.registerFactory(() => TrainingPlanCubit(
    generateTrainingPlanUseCase: sl(),
    getCurrentTrainingPlanUseCase: sl(),
  ));
  sl.registerFactory(() => DietPlanCubit(
    generateDietPlanUseCase: sl(),
    getCurrentDietPlanUseCase: sl(),
  ));
  sl.registerFactory(() => ProgressCubit(
    logWorkoutCompletionUseCase: sl(),
    logWeightUseCase: sl(),
    getProgressSummaryUseCase: sl(),
  ));
}
