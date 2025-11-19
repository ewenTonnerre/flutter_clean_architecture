import 'package:dartz/dartz.dart';
import 'package:flutter_clean_architecture/core/errors/exceptions.dart';
import 'package:flutter_clean_architecture/core/errors/failure.dart';
import 'package:flutter_clean_architecture/core/utils/typedef.dart';
import 'package:flutter_clean_architecture/src/authentication/data/datasources/auth_remote_datasource.dart';
import 'package:flutter_clean_architecture/src/authentication/data/models/user_model.dart';
import 'package:flutter_clean_architecture/src/authentication/domain/entities/user.dart';
import 'package:flutter_clean_architecture/src/authentication/domain/repositories/auth_repository.dart';

class AuthRepositoryImplementation implements AuthRepository {
  final AuthRemoteDatasource _remoteDatasource;

  const AuthRepositoryImplementation(this._remoteDatasource);

  @override
  ResultFuture<User> getUser() async {
    try {
      UserModel user = await _remoteDatasource.getUser();

      return Right(user);
    } on ApiException catch (e) {
      return Left(ApiFailure.fromException(e));
    }
  }

  @override
  ResultFuture<User> login(
      {required String email, required String password}) async {
    try {
      UserModel user = await _remoteDatasource.login(
        email: email,
        password: password,
      );

      return Right(user);
    } on ApiException catch (e) {
      return Left(ApiFailure.fromException(e));
    }
  }

  @override
  ResultVoid logout() async {
    try {
      await _remoteDatasource.logout();

      return Right(null);
    } on ApiException catch (e) {
      return Left(ApiFailure.fromException(e));
    }
  }
}
