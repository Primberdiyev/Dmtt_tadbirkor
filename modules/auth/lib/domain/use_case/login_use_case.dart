import 'dart:async';

import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';

class LoginUseCase extends UseCase<void, LoginUseCaseParams> {
  const LoginUseCase({
    required LoginRepository repository,
  }) : _repository = repository;

  final LoginRepository _repository;

  @override
  FutureOr<void> makeRequest(LoginUseCaseParams params) =>
      _repository.login(params);
}
