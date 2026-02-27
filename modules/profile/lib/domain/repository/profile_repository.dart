import 'package:home/home.dart';

abstract class ProfileRepository {
  Future<UserEntity> getUserData();

  Future<UserEntity?> getUserFromLocal();

  Future<UserEntity> getUserFromRemote();

  Future<void> logoutUser();

  Future<void> updateUserData(UserEntity userModel);

  Future<void> saveUserData(UserEntity userModel);
}
