import 'dart:async';
import 'package:common_base/common_base.dart';
import 'package:home/home.dart';
import 'package:profile/profile.dart';

class GetUserInfoUseCase extends UseCase<UserEntity, void> {
  GetUserInfoUseCase({required ProfileRepository repository})
      : _repository = repository;

  final ProfileRepository _repository;
  @override
  FutureOr<UserEntity> makeRequest(params) => _repository.getUserData();
}
