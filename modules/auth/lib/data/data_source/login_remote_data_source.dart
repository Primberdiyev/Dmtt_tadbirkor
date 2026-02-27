import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:network/network.dart';

class LoginRemoteDataSource {
  const LoginRemoteDataSource({
    required ApiService apiService,
  }) : _apiService = apiService;

  final ApiService _apiService;

  Future<UserTokenResponseDto> login(
    LoginRequestDto request,
  ) {
    return _apiService.post(
      Endpoints.token,
      body: request.toJson(),
      parser: ObjectParser(UserTokenResponseDto.fromJson),
    );
  }
}
