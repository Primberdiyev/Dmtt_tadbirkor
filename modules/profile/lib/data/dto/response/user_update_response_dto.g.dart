// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_update_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserUpdateResponseDto _$UserUpdateResponseDtoFromJson(
        Map<String, dynamic> json) =>
    UserUpdateResponseDto(
      id: (json['id'] as num?)?.toInt(),
      lastLogin: json['last_login'] as String?,
      isSuperuser: json['is_superuser'] as bool?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      firstName: json['first_name'] as String?,
      lastName: json['last_name'] as String?,
      username: json['username'] as String?,
      phoneNumber: json['phone_number'] as String?,
      district: json['district'] as String?,
      tgUserId: json['tg_user_id'] as String?,
      role: json['role'] as String?,
      imageUrl: json['image_url'] as String?,
      passport: json['passport'] as String?,
      fcmToken: json['fcm_token'] as String?,
      isActive: json['is_active'] as bool?,
      isStaff: json['is_staff'] as bool?,
      email: json['email'] as String?,
      dateJoined: json['date_joined'] as String?,
      region: (json['region'] as num?)?.toInt(),
      city: (json['city'] as num?)?.toInt(),
      dmtt: (json['dmtt'] as num?)?.toInt(),
      groups: (json['groups'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
      userPermissions: (json['user_permissions'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
    );

Map<String, dynamic> _$UserUpdateResponseDtoToJson(
        UserUpdateResponseDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'last_login': instance.lastLogin,
      'is_superuser': instance.isSuperuser,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'username': instance.username,
      'phone_number': instance.phoneNumber,
      'district': instance.district,
      'tg_user_id': instance.tgUserId,
      'role': instance.role,
      'image_url': instance.imageUrl,
      'passport': instance.passport,
      'fcm_token': instance.fcmToken,
      'is_active': instance.isActive,
      'is_staff': instance.isStaff,
      'email': instance.email,
      'date_joined': instance.dateJoined,
      'region': instance.region,
      'city': instance.city,
      'dmtt': instance.dmtt,
      'groups': instance.groups,
      'user_permissions': instance.userPermissions,
    };
