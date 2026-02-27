part of 'profile_bloc.dart';

@immutable
abstract class ProfileEvent {
  const ProfileEvent();
}

class GetUserDataEvent extends ProfileEvent {
  const GetUserDataEvent();
}

class LogoutUserEvent extends ProfileEvent {
  const LogoutUserEvent();
}

class UpdateUserDataEvent extends ProfileEvent {
  const UpdateUserDataEvent({required this.userModel});

  final UserEntity userModel;
}

class ResetUpdateStatusEvent extends ProfileEvent {
  const ResetUpdateStatusEvent();
}
