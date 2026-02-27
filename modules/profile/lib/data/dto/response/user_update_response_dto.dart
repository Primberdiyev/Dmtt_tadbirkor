import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_update_response_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class UserUpdateResponseDto {
  const UserUpdateResponseDto({
    this.id,
    this.lastLogin,
    this.isSuperuser,
    this.createdAt,
    this.updatedAt,
    this.firstName,
    this.lastName,
    this.username,
    this.phoneNumber,
    this.district,
    this.tgUserId,
    this.role,
    this.imageUrl,
    this.passport,
    this.fcmToken,
    this.isActive,
    this.isStaff,
    this.email,
    this.dateJoined,
    this.region,
    this.city,
    this.dmtt,
    this.groups,
    this.userPermissions,
  });
  factory UserUpdateResponseDto.fromJson(Map<String, dynamic> json) =>
      _$UserUpdateResponseDtoFromJson(json);

  final int? id;
  final String? lastLogin;
  final bool? isSuperuser;
  final String? createdAt;
  final String? updatedAt;
  final String? firstName;
  final String? lastName;
  final String? username;
  final String? phoneNumber;
  final String? district;
  final String? tgUserId;
  final String? role;
  final String? imageUrl;
  final String? passport;
  final String? fcmToken;
  final bool? isActive;
  final bool? isStaff;
  final String? email;
  final String? dateJoined;
  final int? region;
  final int? city;
  final int? dmtt;
  final List<int>? groups;
  final List<int>? userPermissions;

  Map<String, dynamic> toJson() => _$UserUpdateResponseDtoToJson(this);
}
