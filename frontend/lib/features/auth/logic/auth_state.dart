part of "auth_notifier.dart";

sealed class AuthState {}

final class AuthInitial extends AuthState {}

final class AuthLoggedIn extends AuthState {
  final UserModel user;
  AuthLoggedIn(this.user);
}

final class Authenticated extends AuthState {
  final String token;
  Authenticated(this.token);
}

final class UnAuthenticated extends AuthState {
  final String? message;
  UnAuthenticated([this.message]);
}

final class AuthLoading extends AuthState {}

final class AuthSignUp extends AuthState {}

final class AuthError extends AuthState {
  final String error;
  AuthError(this.error);
}
