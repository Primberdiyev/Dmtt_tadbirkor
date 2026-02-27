part of 'auth_bloc.dart';

@freezed
abstract class AuthState with _$AuthState {
  const factory AuthState({
    @Default(Statuses.initial) Statuses loginStatus,
    Failure? error,
    AuthStatuses? authStatus,
    bool? isInstalled,
  }) = _AuthState;

  const AuthState._();
}
