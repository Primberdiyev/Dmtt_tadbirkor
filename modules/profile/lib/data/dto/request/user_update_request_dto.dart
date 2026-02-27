import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_update_request_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class UserUpdateRequestDto {
  const UserUpdateRequestDto({
    this.firstName,
    this.lastName,
    this.phoneNumber,
  });
  factory UserUpdateRequestDto.fromJson(Map<String, dynamic> json) =>
      _$UserUpdateRequestDtoFromJson(json);

  final String? firstName;
  final String? lastName;
  final String? phoneNumber;

  Map<String, dynamic> toJson() => _$UserUpdateRequestDtoToJson(this);
}
