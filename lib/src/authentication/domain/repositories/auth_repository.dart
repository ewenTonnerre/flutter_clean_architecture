import 'package:flutter_clean_architecture/core/utils/typedef.dart';
import 'package:flutter_clean_architecture/src/authentication/domain/entities/user.dart';

abstract class AuthRepository {
  const AuthRepository();

  ResultFuture<User> getUser();

  ResultFuture<User> login({
    required String email,
    required String password,
  });

  ResultVoid logout();
}
