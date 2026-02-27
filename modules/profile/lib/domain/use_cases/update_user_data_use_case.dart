import 'package:common_base/common_base.dart';
import 'package:home/home.dart';
import 'package:profile/profile.dart';

class UpdateUserDataUseCase extends UseCase<void, UserEntity> {
  UpdateUserDataUseCase({required ProfileRepository repository})
      : _repository = repository;

  final ProfileRepository _repository;
  @override
  void makeRequest(params) => _repository.updateUserData(params);
}
