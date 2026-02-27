part of 'profile_bloc.dart';

@immutable
@freezed
abstract class ProfileState with _$ProfileState {
  const factory ProfileState({
    Failure? error,
    @Default(Statuses.initial) Statuses getUserDataStatus,
    @Default(Statuses.initial) Statuses updateUserDataStatus,
    UserEntity? user,
  }) = _ProfileState;

  const ProfileState._();
}
