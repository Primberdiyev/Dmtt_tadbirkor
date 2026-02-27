import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginLocaleDataSource {
  const LoginLocaleDataSource({
    required TokensStorage tokensStorage,
  }) : _tokensStorage = tokensStorage;

  final TokensStorage _tokensStorage;
  static const String _isInstalledKey = 'isInstalled';
  static SharedPreferences? _prefs;

  static Future<void> initPrefs() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  Future<void> saveUserTokens(
    UserTokenResponseDto response,
  ) async {
    await Future.wait([
      _tokensStorage.writeAccessToken(response.access),
      _tokensStorage.writeRefreshToken(response.refresh),
    ]);
  }

  Future<bool> isRegistered() async {
    final token = await _tokensStorage.readAccessToken();
    return token != null;
  }

  Future<void> saveInstallingValue(bool value) async {
    await _prefs?.setBool(_isInstalledKey, value);
  }

  Future<bool> getInstallingValue() async {
    if (_prefs == null) {
      await initPrefs();
    }
    return _prefs?.getBool(_isInstalledKey) ?? false;
  }
}
