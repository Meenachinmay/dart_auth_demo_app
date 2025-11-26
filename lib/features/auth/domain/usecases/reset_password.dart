// This is typically just a placeholder as "Reset Password" is often the same as "Forgot Password"
// (sending the email) in standard Firebase flows unless we implement the deep link handling 
// inside the app. For now, I will leave it as a TODO or mapped to the same logic if needed.
// But since we created the file, let's make it a valid usecase that might take a new password
// if the user is already logged in and wants to change it? 
// Or if we are handling the deep link parameter.
// For this demo, I'll implement it as a "Update Password" feature for a logged-in user, 
// or we can just leave it empty if not strictly required yet.
// Let's just genericize it.

import 'package:dart_auth_demo/core/error/failures.dart';
import 'package:dart_auth_demo/core/usecases/usecase.dart';
import 'package:dart_auth_demo/features/auth/domain/repositories/auth_repository.dart';
import 'package:fpdart/fpdart.dart';

class ResetPassword implements UseCase<void, ResetPasswordParams> {
  final AuthRepository repository;

  ResetPassword(this.repository);

  @override
  Future<Either<Failure, void>> call(ResetPasswordParams params) async {
    // This might need a specific method in repository like 'updatePassword'
    // For now, we haven't defined 'updatePassword' in the Repo.
    // I will assume this file was for 'Forgot Password' redundancy or future use.
    // I'll return a generic failure for now or just not implement logic until clarified.
    return Left(AuthFailure("Not implemented yet"));
  }
}

class ResetPasswordParams {
  final String newPassword;
  ResetPasswordParams({required this.newPassword});
}
