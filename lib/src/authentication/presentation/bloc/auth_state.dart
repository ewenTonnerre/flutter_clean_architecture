part of 'auth_bloc.dart';

abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {
  const AuthLoading();
}

class AuthLoginLoading extends AuthState {
  const AuthLoginLoading();
}

class Authenticated extends AuthState {
  final User user;
  const Authenticated({required this.user});

  @override
  List<Object?> get props => [user.id];
}

class Unauthenticated extends AuthState {
  const Unauthenticated();
}

class AuthError extends AuthState {
  final String message;
  final int? statusCode;

  const AuthError({required this.message, this.statusCode});

  @override
  List<Object?> get props => [message, statusCode];
}
