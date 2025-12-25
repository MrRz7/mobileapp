import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/user.dart';
import '../entities/user_profile.dart';
import '../repositories/user_repository.dart';
import 'validate_profile_usecase.dart';

class SaveUserProfileUseCase implements UseCase<User, SaveProfileParams> {
  final UserRepository repository;
  
  SaveUserProfileUseCase(this.repository);
  
  @override
  Future<Either<Failure, User>> call(SaveProfileParams params) async {
    // Validate profile first
    final validationResult = ValidateProfileUseCase().call(params.profile);
    
    return validationResult.fold(
      (failure) => Left(failure),
      (_) => repository.saveProfile(params.userId, params.profile),
    );
  }
}

class SaveProfileParams extends Equatable {
  final String userId;
  final UserProfile profile;
  
  const SaveProfileParams({required this.userId, required this.profile});
  
  @override
  List<Object?> get props => [userId, profile];
}
