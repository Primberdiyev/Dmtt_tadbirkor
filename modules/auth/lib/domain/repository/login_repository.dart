import 'package:auth/auth.dart';

abstract interface class LoginRepository {
  Future<void> login(LoginUseCaseParams params);

  Future<bool> isRegistered();

  Future<void> saveInstallingValue();

  Future<bool> getInstallingValue();
}
