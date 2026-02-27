import 'dart:async';

import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';

class SaveInstallingValueUseCase extends UseCase<void, EmptyUseCaseParams> {
  SaveInstallingValueUseCase({required LoginRepository repository})
      : _repository = repository;

  final LoginRepository _repository;
  @override
  FutureOr<void> makeRequest(EmptyUseCaseParams params) =>
      _repository.saveInstallingValue();
}
