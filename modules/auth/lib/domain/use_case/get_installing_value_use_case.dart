import 'dart:async';

import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';

class GetInstallingValueUseCase extends UseCase<bool, EmptyUseCaseParams> {
  GetInstallingValueUseCase({required LoginRepository repository})
      : _repository = repository;

  final LoginRepository _repository;
  @override
  FutureOr<bool> makeRequest(EmptyUseCaseParams params) =>
      _repository.getInstallingValue();
}
