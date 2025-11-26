import 'package:dart_auth_demo/core/error/failures.dart';
import 'package:dart_auth_demo/core/usecases/usecase.dart';
import 'package:dart_auth_demo/features/auth/domain/repositories/auth_repository.dart';
import 'package:fpdart/fpdart.dart';

class DeleteAccount implements UseCase<void, NoParams> {
  final AuthRepository repository;

  DeleteAccount(this.repository);

  @override
  Future<Either<Failure, void>> call(NoParams params) async {
    return await repository.deleteAccount();
  }
}
