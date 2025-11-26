import 'package:dart_auth_demo/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:dart_auth_demo/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:dart_auth_demo/features/auth/domain/repositories/auth_repository.dart';
import 'package:dart_auth_demo/features/auth/domain/usecases/delete_account.dart';
import 'package:dart_auth_demo/features/auth/domain/usecases/forgot_password.dart';
import 'package:dart_auth_demo/features/auth/domain/usecases/login_user.dart';
import 'package:dart_auth_demo/features/auth/domain/usecases/signup_user.dart';
import 'package:dart_auth_demo/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';

final serviceLocator = GetIt.instance;

Future<void> initDependencies() async {
  _initAuth();
}

void _initAuth() {
  // External
  serviceLocator.registerLazySingleton(() => FirebaseAuth.instance);

  // Data Source
  serviceLocator.registerFactory<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(
      firebaseAuth: serviceLocator(),
    ),
  );

  // Repository
  serviceLocator.registerFactory<AuthRepository>(
    () => AuthRepositoryImpl(
      serviceLocator(),
    ),
  );

  // Use Cases
  serviceLocator.registerFactory(
    () => LoginUser(serviceLocator()),
  );
  serviceLocator.registerFactory(
    () => SignupUser(serviceLocator()),
  );
  serviceLocator.registerFactory(
    () => ForgotPassword(serviceLocator()),
  );
  serviceLocator.registerFactory(
    () => DeleteAccount(serviceLocator()),
  );

  // Bloc
  serviceLocator.registerLazySingleton(
    () => AuthBloc(
      loginUser: serviceLocator(),
      signupUser: serviceLocator(),
      forgotPassword: serviceLocator(),
      deleteAccount: serviceLocator(),
      authRepository: serviceLocator(),
    ),
  );
}
