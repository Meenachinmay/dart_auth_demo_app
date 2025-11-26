import 'package:dart_auth_demo/core/error/failures.dart';
import 'package:dart_auth_demo/core/usecases/usecase.dart';
import 'package:dart_auth_demo/features/auth/domain/entities/user.dart';
import 'package:dart_auth_demo/features/auth/domain/repositories/auth_repository.dart';
import 'package:fpdart/fpdart.dart';

class SignupUser implements UseCase<UserEntity, SignupUserParams> {
  final AuthRepository repository;

  SignupUser(this.repository);

  @override
  Future<Either<Failure, UserEntity>> call(SignupUserParams params) async {
    return await repository.signupUser(
      email: params.email,
      password: params.password,
    );
  }
}

class SignupUserParams {
  final String email;
  final String password;

  SignupUserParams({required this.email, required this.password});
}
