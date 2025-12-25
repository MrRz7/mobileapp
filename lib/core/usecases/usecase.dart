import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../error/failures.dart';

/// Base class for async use cases that return Either<Failure, T>
abstract class UseCase<Type, Params> {
  Future<Either<Failure, Type>> call(Params params);
}

/// Base class for sync use cases that return Either<Failure, T>
abstract class SyncUseCase<Type, Params> {
  Either<Failure, Type> call(Params params);
}

/// Use when no parameters are needed
class NoParams extends Equatable {
  const NoParams();
  
  @override
  List<Object?> get props => [];
}
