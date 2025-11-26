import 'package:dart_auth_demo/core/error/failures.dart';
import 'package:dart_auth_demo/features/auth/domain/entities/user.dart';
import 'package:fpdart/fpdart.dart'; // Using fpdart for Either

abstract class AuthRepository {
  Future<Either<Failure, UserEntity>> loginUser({
    required String email,
    required String password,
  });

  Future<Either<Failure, UserEntity>> signupUser({
    required String email,
    required String password,
  });

  Future<Either<Failure, void>> forgotPassword({required String email});

  // Reset Password typically happens via deep link handling or just requesting the email
  // If "Reset Password" means "Change Password" while logged in, that's different.
  // Usually "Forgot Password" sends the email. "Reset" is the action from the link.
  // For this demo, I'll assume "ResetPassword" might be "Update Password" or similar if authenticated?
  // Or maybe the user means the complete flow. 
  // Standard Firebase "Forgot Password" sends an email. The user clicks it and handles it on web or app deep link.
  // I will keep forgotPassword (send reset email) and maybe 'confirmPasswordReset' if we handle deep links.
  // For now, I'll include generic 'resetPassword' as a placeholder if they strictly requested it, 
  // but usually 'forgotPassword' is the trigger.
  
  Future<Either<Failure, void>> deleteAccount();
  
  // Helper to check current status
  Future<Either<Failure, UserEntity?>> getCurrentUser();
  
  Future<Either<Failure, void>> logout();
}
