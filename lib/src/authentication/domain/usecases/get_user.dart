import 'package:flutter_clean_architecture/core/usecase/usecase.dart';
import 'package:flutter_clean_architecture/core/utils/typedef.dart';
import 'package:flutter_clean_architecture/src/authentication/domain/entities/user.dart';
import 'package:flutter_clean_architecture/src/authentication/domain/repositories/auth_repository.dart';

class GetUser extends UsecaseWithoutParams<User> {
  const GetUser(this._repository);

  final AuthRepository _repository;

  @override
  ResultFuture<User> call() {
    return _repository.getUser();
  }
}
