import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:home/home.dart';
part 'user_data_response_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class UserDataResponseDto {
  const UserDataResponseDto({
    required this.id,
    this.lastLogin,
    this.isSuperuser,
    this.createdAt,
    this.updatedAt,
    this.firstName,
    this.lastName,
    this.username,
    this.phoneNumber,
    this.password,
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
    this.mainDmtt,
  });

  factory UserDataResponseDto.fromJson(Map<String, dynamic> json) =>
      _$UserDataResponseDtoFromJson(json);

  final int id;
  final DateTime? lastLogin;
  final bool? isSuperuser;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? firstName;
  final String? lastName;
  final String? username;
  final String? phoneNumber;
  final String? password;
  final String? district;
  final String? tgUserId;
  final String? role;
  final MainDmtt? mainDmtt;
  final String? imageUrl;
  final String? passport;
  final String? fcmToken;
  final bool? isActive;
  final bool? isStaff;
  final String? email;
  final DateTime? dateJoined;
  final int? region;
  final int? city;
  final int? dmtt;
  final List<int>? groups;
  final List<int>? userPermissions;
}

class MainDmtt {
  const MainDmtt({
    required this.id,
    required this.name,
    required this.hasShortGroup,
    required this.hasEmployeeAttendance,
  });
  factory MainDmtt.fromJson(Map<String, dynamic> json) => MainDmtt(
      id: json['id'],
      name: json['name'],
      hasShortGroup: json['has_short_group'],
      hasEmployeeAttendance: json['has_employee_attendance']);
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'has_short_group': hasShortGroup,
      'has_employee_attendance': hasEmployeeAttendance,
    };
  }

  final int id;
  final String name;
  final bool hasShortGroup;
  final bool? hasEmployeeAttendance;
}

extension UserDto on UserDataResponseDto {
  UserEntity toEntity() {
    return UserEntity(
      firstName: firstName ?? '',
      lastName: lastName ?? '',
      district: district ?? '',
      dmtt: mainDmtt?.name ?? '',
      imageUrl: imageUrl,
      userId: id,
      phoneNumber: phoneNumber ?? '',
      hasShortGroup: mainDmtt?.hasShortGroup ?? false,
      hasEmployeeAttendance: mainDmtt?.hasEmployeeAttendance ?? false,
    );
  }
}
