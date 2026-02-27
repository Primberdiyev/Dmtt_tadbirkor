import 'package:common_base/endpoints.dart';
import 'package:network/network.dart';
import 'package:profile/profile.dart';

abstract class ProfileRemoteDataSource {
  Future<UserDataResponseDto> getUserData();

  Future<UserUpdateResponseDto> updateUserData(UserUpdateRequestDto params);
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  ProfileRemoteDataSourceImpl({
    required ApiService apiService,
  }) : _apiService = apiService;

  final ApiService _apiService;
  @override
  Future<UserDataResponseDto> getUserData() async {
    final result = await _apiService.get(
      Endpoints.users,
      parser: ObjectParser(
        UserDataResponseDto.fromJson,
      ),
    );
    return result;
  }

  @override
  Future<UserUpdateResponseDto> updateUserData(UserUpdateRequestDto params) {
    return _apiService.patch(
      Endpoints.users,
      body: params.toJson(),
      parser: ObjectParser(UserUpdateResponseDto.fromJson),
    );
  }
}
