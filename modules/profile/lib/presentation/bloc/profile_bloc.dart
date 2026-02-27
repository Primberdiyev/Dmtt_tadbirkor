import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:home/home.dart';
import 'package:network/network.dart';
import 'package:profile/profile.dart';
part 'profile_event.dart';
part 'profile_state.dart';
part 'profile_bloc.freezed.dart';

class ProfileBloc extends BaseBloc<ProfileEvent, ProfileState> {
  ProfileBloc(
      {required GetUserInfoUseCase getUserDataUseCase,
      required LogoutUserUseCase logoutUserUseCase,
      required UpdateUserDataUseCase updateUserDataUseCase})
      : _getUserDataUseCase = getUserDataUseCase,
        _logoutUserUseCase = logoutUserUseCase,
        _updateUserDataUseCase = updateUserDataUseCase,
        super(ProfileState()) {
    on<GetUserDataEvent>(_getUserData);
    on<LogoutUserEvent>(logoutUser);
    on<UpdateUserDataEvent>(_updateUserData);
    on<ResetUpdateStatusEvent>((event, emit) {
      emit(state.copyWith(updateUserDataStatus: Statuses.initial));
    });
  }
  final GetUserInfoUseCase _getUserDataUseCase;
  final LogoutUserUseCase _logoutUserUseCase;
  final UpdateUserDataUseCase _updateUserDataUseCase;

  Future<void> _getUserData(
      GetUserDataEvent event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(getUserDataStatus: Statuses.loading));
    final result = await _getUserDataUseCase(
      EmptyUseCaseParams(),
    );
    result.fold(
      onFailure: (e) => emit(
        state.copyWith(
          error: e,
          getUserDataStatus: Statuses.error,
        ),
      ),
      onSuccess: (user) => emit(
        state.copyWith(
          user: user,
          getUserDataStatus: Statuses.success,
        ),
      ),
    );
  }

  Future<void> logoutUser(
      LogoutUserEvent event, Emitter<ProfileState> emit) async {
    await _logoutUserUseCase(EmptyUseCaseParams());
  }

  Future<void> _updateUserData(
      UpdateUserDataEvent event, Emitter<ProfileState> emit) async {
    emit(
      state.copyWith(
        updateUserDataStatus: Statuses.loading,
      ),
    );
    final result = await _updateUserDataUseCase(event.userModel);
    result.fold(
        onFailure: (e) => emit(
              state.copyWith(
                error: e,
                updateUserDataStatus: Statuses.error,
              ),
            ),
        onSuccess: (_) {
          emit(state.copyWith(
            updateUserDataStatus: Statuses.success,
          ));
          add(GetUserDataEvent());
        });
  }
}
