import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:flutter_clean_architecture/core/api/api_client.dart';
import 'package:flutter_clean_architecture/core/user_secure_storage.dart';
import 'package:flutter_clean_architecture/src/authentication/data/datasources/auth_remote_datasource.dart';
import 'package:flutter_clean_architecture/src/authentication/data/repositories/auth_repository_implementation.dart';
import 'package:flutter_clean_architecture/src/authentication/domain/repositories/auth_repository.dart';
import 'package:flutter_clean_architecture/src/authentication/domain/usecases/get_user.dart';
import 'package:flutter_clean_architecture/src/authentication/domain/usecases/login.dart';
import 'package:flutter_clean_architecture/src/authentication/domain/usecases/logout.dart';
import 'package:flutter_clean_architecture/src/authentication/presentation/bloc/auth_bloc.dart';

var getIt = GetIt.instance;

void setup() {
  getIt
    // App Logic
    ..registerFactory(() => AuthBloc(
          getUser: getIt<GetUser>(),
          login: getIt<Login>(),
          logout: getIt<Logout>(),
        ))

    // Use Cases
    ..registerLazySingleton(() => GetUser(getIt()))
    ..registerLazySingleton(() => Login(getIt()))
    ..registerLazySingleton(() => Logout(getIt()))

    // Repositories
    ..registerLazySingleton<AuthRepository>(
        () => AuthRepositoryImplementation(getIt()))

    // Data Sources
    ..registerLazySingleton<AuthRemoteDatasource>(
        () => AuthRemoteDatasourceImplementation(
              apiClient: getIt(),
              userSecureStorage: getIt(),
            ))

    // Core
    ..registerSingleton(Dio())
    ..registerSingleton(FlutterSecureStorage())
    ..registerFactory(
        () => UserSecureStorage(storage: getIt<FlutterSecureStorage>()))
    ..registerFactory(() => ApiClient(
          dio: getIt<Dio>(),
          userSecureStorage: getIt<UserSecureStorage>(),
        ));
}
