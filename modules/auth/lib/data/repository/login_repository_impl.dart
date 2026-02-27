import 'package:auth/auth.dart';

class LoginRepositoryImpl implements LoginRepository {
  const LoginRepositoryImpl({
    required LoginRemoteDataSource remoteDataSource,
    required LoginLocaleDataSource localeDataSource,
  })  : _remoteDataSource = remoteDataSource,
        _localeDataSource = localeDataSource;

  final LoginRemoteDataSource _remoteDataSource;
  final LoginLocaleDataSource _localeDataSource;

  @override
  Future<void> login(LoginUseCaseParams params) async {
    final UserTokenResponseDto response = await _remoteDataSource.login(
      LoginRequestDto(
        username: params.username,
        password: params.password,
        fcmToken: params.fcmToken,
      ),
    );
    await _localeDataSource.saveUserTokens(response);
  }

  @override
  Future<bool> isRegistered() async {
    return await _localeDataSource.isRegistered();
  }

  @override
  Future<bool> getInstallingValue() async {
    final value = await _localeDataSource.getInstallingValue();
    return value;
  }

  @override
  Future<void> saveInstallingValue() async {
    _localeDataSource.saveInstallingValue(true);
  }
}
