import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';
part 'auth_event.dart';
part 'auth_state.dart';
part 'auth_bloc.freezed.dart';

class AuthBloc extends BaseBloc<AuthEvent, AuthState> {
  AuthBloc({
    required LoginUseCase loginUseCase,
    required CheckIsRegisteredUseCase checkIsRegisteredUseCase,
    required SaveInstallingValueUseCase saveInstallingValueUseCase,
    required GetInstallingValueUseCase getInstallingValueUseCase,
  })  : _loginUseCase = loginUseCase,
        _checkIsRegisteredUseCase = checkIsRegisteredUseCase,
        _saveInstallingValueUseCase = saveInstallingValueUseCase,
        _getInstallingValueUseCase = getInstallingValueUseCase,
        super(AuthState()) {
    on<SetLoginEvent>(_login);
    // on<CheckIsRegisteredEvent>(_checkIsRegistered);
    // on<GetInstallingValueEvent>(getInstallingValue);
    on<SaveInstallingValueEvent>(saveInstallingValue);
    on<CheckInitialStatusEvent>(_checkInitialStatus);
  }

  final LoginUseCase _loginUseCase;
  final CheckIsRegisteredUseCase _checkIsRegisteredUseCase;
  final SaveInstallingValueUseCase _saveInstallingValueUseCase;
  final GetInstallingValueUseCase _getInstallingValueUseCase;

  Future<void> _login(SetLoginEvent event, Emitter<AuthState> emit) async {
    emit(
      state.copyWith(
        error: null,
        loginStatus: Statuses.loading,
      ),
    );

    final result = await _loginUseCase(
      LoginUseCaseParams(
        username: event.username,
        password: event.password,
        fcmToken: 'empty',
      ),
    );

    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          error: f,
          loginStatus: Statuses.error,
        ),
      ),
      onSuccess: (s) => emit(
        state.copyWith(
          loginStatus: Statuses.success,
        ),
      ),
    );
  }

  // Future<void> _checkIsRegistered(
  //   CheckIsRegisteredEvent event,
  //   Emitter<AuthState> emit,
  // ) async {
  //   final result = await _checkIsRegisteredUseCase(null);
  //   result.fold(
  //     onFailure: (f) => emit(
  //       state.copyWith(error: f),
  //     ),
  //     onSuccess: (result) {
  //       if (result) {
  //         emit(
  //           state.copyWith(authStatus: AuthStatuses.registered),
  //         );
  //       } else {
  //         emit(
  //           state.copyWith(authStatus: AuthStatuses.notRegistered),
  //         );
  //       }
  //     },
  //   );
  // }

  Future<void> saveInstallingValue(
      SaveInstallingValueEvent event, Emitter<AuthState> emit) async {
    final result = await _saveInstallingValueUseCase(EmptyUseCaseParams());
    result.fold(
      onFailure: (e) => emit(state.copyWith(error: e)),
      onSuccess: (_) => emit(
        state.copyWith(
          isInstalled: true,
        ),
      ),
    );
  }

  Future<void> _checkInitialStatus(
    CheckInitialStatusEvent event,
    Emitter<AuthState> emit,
  ) async {
    final installingResult =
        await _getInstallingValueUseCase(EmptyUseCaseParams());

    installingResult.fold(
      onFailure: (e) => emit(state.copyWith(error: e)),
      onSuccess: (value) => emit(state.copyWith(isInstalled: value)),
    );
    final registeredResult = await _checkIsRegisteredUseCase(null);
    registeredResult.fold(
      onFailure: (f) => emit(state.copyWith(error: f)),
      onSuccess: (isRegistered) {
        if (isRegistered) {
          emit(
            state.copyWith(authStatus: AuthStatuses.registered),
          );
        } else {
          emit(
            state.copyWith(authStatus: AuthStatuses.notRegistered),
          );
        }
      },
    );
  }

  // Future<void> getInstallingValue(
  //     GetInstallingValueEvent event, Emitter<AuthState> emit) async {
  //   final result = await _getInstallingValueUseCase(EmptyUseCaseParams());
  //   result.fold(
  //     onFailure: (e) => emit(state.copyWith(error: e)),
  //     onSuccess: (value) => emit(
  //       state.copyWith(
  //         isInstalled: value,
  //       ),
  //     ),
  //   );
  // }
}
