import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_clean_architecture/src/authentication/domain/entities/user.dart';
import 'package:flutter_clean_architecture/src/authentication/domain/usecases/get_user.dart';
import 'package:flutter_clean_architecture/src/authentication/domain/usecases/login.dart';
import 'package:flutter_clean_architecture/src/authentication/domain/usecases/logout.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc({
    required GetUser getUser,
    required Login login,
    required Logout logout,
  })  : _getUser = getUser,
        _login = login,
        _logout = logout,
        super(AuthInitial()) {
    on<GetUserEvent>(_getUserHandler);
    on<LoginEvent>(_loginHandler);
    on<LogoutEvent>(_logoutHandler);
  }

  final GetUser _getUser;
  final Login _login;
  final Logout _logout;

  Future<void> _getUserHandler(
      GetUserEvent event, Emitter<AuthState> emit) async {
    emit(const AuthLoading());
    final result = await _getUser();

    result.fold(
      (failure) {
        failure.statusCode == 401
            ? emit(Unauthenticated())
            : emit(AuthError(
                message: failure.message, statusCode: failure.statusCode));
      },
      (user) => emit(Authenticated(user: user)),
    );
  }

  Future<void> _loginHandler(LoginEvent event, Emitter<AuthState> emit) async {
    emit(const AuthLoginLoading());
    final result =
        await _login(LoginParams(email: event.email, password: event.password));

    result.fold(
      (failure) => emit(
          AuthError(message: failure.message, statusCode: failure.statusCode)),
      (user) => emit(Authenticated(user: user)),
    );
  }

  Future<void> _logoutHandler(
      LogoutEvent event, Emitter<AuthState> emit) async {
    emit(const AuthLoading());
    final result = await _logout();

    result.fold(
      (failure) => emit(
          AuthError(message: failure.message, statusCode: failure.statusCode)),
      (_) => emit(const Unauthenticated()),
    );
  }
}
