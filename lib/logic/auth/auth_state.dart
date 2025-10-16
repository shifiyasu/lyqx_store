part of 'auth_cubit.dart';

abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthSuccess extends AuthState {
  final String token;
  AuthSuccess({required this.token});
}

class AuthError extends AuthState {
  final String message;
  AuthError(this.message);
}

class AuthLoggedIn extends AuthState {}

class AuthLoggedOut extends AuthState {}
