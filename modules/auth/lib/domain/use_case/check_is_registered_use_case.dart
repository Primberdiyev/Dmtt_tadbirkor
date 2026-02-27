import 'dart:async';

import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';

class CheckIsRegisteredUseCase extends UseCase<bool, void> {
  CheckIsRegisteredUseCase({required LoginRepository repository})
      : _repository = repository;

  final LoginRepository _repository;
  @override
  FutureOr<bool> makeRequest(void params) => _repository.isRegistered();
}
