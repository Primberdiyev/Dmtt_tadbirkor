import 'package:common_base/common_base.dart';

class LoginUseCaseParams extends Equatable {
  const LoginUseCaseParams({
    required this.username,
    required this.password,
    required this.fcmToken,
  });

  final String username;
  final String password;
  final String fcmToken;

  @override
  List<Object?> get props => [
        username,
        password,
        fcmToken,
      ];
}
