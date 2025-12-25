import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String message;
  
  const Failure(this.message);
  
  @override
  List<Object> get props => [message];
}

// Authentication Failures
class AuthFailure extends Failure {
  const AuthFailure(super.message);
  
  factory AuthFailure.invalidCredentials() => 
    const AuthFailure('Invalid email or password');
  
  factory AuthFailure.emailInUse() => 
    const AuthFailure('Email is already registered. Please sign in instead.');
  
  factory AuthFailure.weakPassword() => 
    const AuthFailure('Password must be at least 8 characters with numbers and letters');
  
  factory AuthFailure.networkError() => 
    const AuthFailure('Network error. Please check your connection and try again.');
  
  factory AuthFailure.cancelled() => 
    const AuthFailure('Authentication was cancelled');
  
  factory AuthFailure.userNotFound() => 
    const AuthFailure('No account found with this email');
}

// Validation Failures
class ValidationFailure extends Failure {
  final List<String> invalidFields;
  
  const ValidationFailure(super.message, {this.invalidFields = const []});
  
  factory ValidationFailure.invalidWeight() => 
    const ValidationFailure('Weight must be between 20kg and 300kg', 
      invalidFields: ['weight']);
  
  factory ValidationFailure.invalidHeight() => 
    const ValidationFailure('Height must be between 100cm and 250cm', 
      invalidFields: ['height']);
  
  factory ValidationFailure.invalidAge() => 
    const ValidationFailure('Age must be between 13 and 120 years', 
      invalidFields: ['age']);
  
  factory ValidationFailure.missingFields(List<String> fields) => 
    ValidationFailure('Missing required fields: ${fields.join(", ")}', 
      invalidFields: fields);
  
  @override
  List<Object> get props => [message, invalidFields];
}

// Data Failures
class DataFailure extends Failure {
  const DataFailure(super.message);
  
  factory DataFailure.networkUnavailable() => 
    const DataFailure('Network unavailable. Using cached data.');
  
  factory DataFailure.parseError(String details) => 
    DataFailure('Failed to parse data: $details');
  
  factory DataFailure.notFound() => 
    const DataFailure('Requested data not found');
  
  factory DataFailure.syncConflict() => 
    const DataFailure('Data sync conflict detected');
}

// Domain/Business Logic Failures
class DomainFailure extends Failure {
  const DomainFailure(super.message);
  
  factory DomainFailure.incompleteProfile(List<String> missingFields) => 
    DomainFailure('Profile incomplete. Missing: ${missingFields.join(", ")}');
  
  factory DomainFailure.generationFailed(String reason) => 
    DomainFailure('Failed to generate plan: $reason');
  
  factory DomainFailure.invalidInput(String details) => 
    DomainFailure('Invalid input: $details');
}

// Cache Failures
class CacheFailure extends Failure {
  const CacheFailure(super.message);
  
  factory CacheFailure.readError() => 
    const CacheFailure('Failed to read from cache');
  
  factory CacheFailure.writeError() => 
    const CacheFailure('Failed to write to cache');
}
