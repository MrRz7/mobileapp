import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/user.dart';
import '../../domain/entities/user_profile.dart';
import '../../domain/entities/health_metrics.dart';
import '../../domain/usecases/save_user_profile_usecase.dart';
import '../../domain/usecases/get_user_profile_usecase.dart';
import '../../domain/usecases/calculate_health_metrics_usecase.dart';

// States
abstract class ProfileState extends Equatable {
  const ProfileState();
  
  @override
  List<Object?> get props => [];
}

class ProfileInitial extends ProfileState {
  const ProfileInitial();
}

class ProfileLoading extends ProfileState {
  const ProfileLoading();
}

class ProfileLoaded extends ProfileState {
  final User user;
  final HealthMetrics? metrics;
  
  const ProfileLoaded({required this.user, this.metrics});
  
  @override
  List<Object?> get props => [user, metrics];
}

class ProfileError extends ProfileState {
  final String message;
  
  const ProfileError(this.message);
  
  @override
  List<Object?> get props => [message];
}

// Cubit
class ProfileCubit extends Cubit<ProfileState> {
  final SaveUserProfileUseCase saveUserProfileUseCase;
  final GetUserProfileUseCase getUserProfileUseCase;
  final CalculateHealthMetricsUseCase calculateHealthMetricsUseCase;
  
  ProfileCubit({
    required this.saveUserProfileUseCase,
    required this.getUserProfileUseCase,
    required this.calculateHealthMetricsUseCase,
  }) : super(const ProfileInitial());
  
  Future<void> loadProfile(String userId) async {
    emit(const ProfileLoading());
    
    final result = await getUserProfileUseCase(userId);
    
    result.fold(
      (failure) => emit(ProfileError(failure.message)),
      (user) {
        HealthMetrics? metrics;
        if (user.profile != null) {
          final metricsResult = calculateHealthMetricsUseCase(user.profile!);
          metricsResult.fold(
            (_) => null,
            (m) => metrics = m,
          );
        }
        emit(ProfileLoaded(user: user, metrics: metrics));
      },
    );
  }
  
  Future<void> saveProfile(String userId, UserProfile profile) async {
    emit(const ProfileLoading());
    
    final result = await saveUserProfileUseCase(SaveProfileParams(
      userId: userId,
      profile: profile,
    ));
    
    result.fold(
      (failure) => emit(ProfileError(failure.message)),
      (user) {
        HealthMetrics? metrics;
        if (user.profile != null) {
          final metricsResult = calculateHealthMetricsUseCase(user.profile!);
          metricsResult.fold(
            (_) => null,
            (m) => metrics = m,
          );
        }
        emit(ProfileLoaded(user: user, metrics: metrics));
      },
    );
  }
}
