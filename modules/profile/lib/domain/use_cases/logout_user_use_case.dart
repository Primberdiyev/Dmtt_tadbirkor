import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:profile/profile.dart';

class LogoutUserUseCase extends UseCase<void, EmptyUseCaseParams> {
  LogoutUserUseCase({required ProfileRepository repository})
      : _repository = repository;

  final ProfileRepository _repository;
  @override
  FutureOr<void> makeRequest(EmptyUseCaseParams params) =>
      _repository.logoutUser();
}
