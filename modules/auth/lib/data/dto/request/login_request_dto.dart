import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_request_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class LoginRequestDto {
  const LoginRequestDto({
    required this.username,
    required this.password,
    required this.fcmToken,
  });

  final String username;
  final String password;
  final String fcmToken;

  Map<String, dynamic> toJson() => _$LoginRequestDtoToJson(this);
}
