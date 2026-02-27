import 'package:home/home.dart';
import 'package:profile/profile.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  ProfileRepositoryImpl(
      {required ProfileRemoteDataSource remoteDataSource,
      required ProfileLocalDataSource profileLocalDataSource,
      required HomeLocalDataSource homeLocalDataSource})
      : _remoteDataSource = remoteDataSource,
        _profileLocalDataSource = profileLocalDataSource,
        _homeLocalDataSource = homeLocalDataSource;

  final ProfileRemoteDataSource _remoteDataSource;
  final ProfileLocalDataSource _profileLocalDataSource;
  final HomeLocalDataSource _homeLocalDataSource;
  @override
  Future<UserEntity> getUserData() async {
    // final userData = _homeLocalDataSource.getUserData();
    // if (userData == null) {
    //   final user = await getUserFromRemote();
    //   return user;
    // } else {
    final user = getUserFromRemote();
    return user;
  }

  @override
  Future<void> logoutUser() async {
    _profileLocalDataSource.logoutUser();
    _homeLocalDataSource.clearBox();
  }

  @override
  Future<void> updateUserData(UserEntity userModel) async {
    await _remoteDataSource.updateUserData(
      UserUpdateRequestDto(
        firstName: userModel.firstName,
        lastName: userModel.lastName,
        phoneNumber: userModel.phoneNumber,
      ),
    );
    _homeLocalDataSource.saveUser(userModel);
  }

  @override
  Future<void> saveUserData(UserEntity userModel) async {
    _homeLocalDataSource.saveUser(userModel);
  }

  @override
  Future<UserEntity?> getUserFromLocal() async {
    final userData = _homeLocalDataSource.getUserData();
    if (userData != null) {
      return userData;
    } else {
      final userData = await getUserData();
      return userData;
    }
  }

  @override
  Future<UserEntity> getUserFromRemote() async {
    final userAllData = await _remoteDataSource.getUserData();
    final user = userAllData.toEntity();
    saveUserData(user);
    return user;
  }
}
