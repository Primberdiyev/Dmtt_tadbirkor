part of 'auth_bloc.dart';

@immutable
sealed class AuthEvent {
  const AuthEvent();
}

class SetLoginEvent extends AuthEvent {
  const SetLoginEvent({
    required this.username,
    required this.password,
  });

  final String username;
  final String password;
}

// class CheckIsRegisteredEvent extends AuthEvent {}

// class GetInstallingValueEvent extends AuthEvent {}

class SaveInstallingValueEvent extends AuthEvent {}

class CheckInitialStatusEvent extends AuthEvent {}
