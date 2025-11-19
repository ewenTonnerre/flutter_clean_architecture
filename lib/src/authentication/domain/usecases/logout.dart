import 'package:flutter_clean_architecture/core/usecase/usecase.dart';
import 'package:flutter_clean_architecture/core/utils/typedef.dart';
import 'package:flutter_clean_architecture/src/authentication/domain/repositories/auth_repository.dart';

class Logout extends UsecaseWithoutParams<void> {
  const Logout(this._repository);

  final AuthRepository _repository;

  @override
  ResultVoid call() {
    return _repository.logout();
  }
}
