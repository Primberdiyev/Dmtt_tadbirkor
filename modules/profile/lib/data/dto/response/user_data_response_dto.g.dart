// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_data_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserDataResponseDto _$UserDataResponseDtoFromJson(Map<String, dynamic> json) =>
    UserDataResponseDto(
      id: (json['id'] as num).toInt(),
      lastLogin: json['last_login'] == null
          ? null
          : DateTime.parse(json['last_login'] as String),
      isSuperuser: json['is_superuser'] as bool?,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
      firstName: json['first_name'] as String?,
      lastName: json['last_name'] as String?,
      username: json['username'] as String?,
      phoneNumber: json['phone_number'] as String?,
      password: json['password'] as String?,
      district: json['district'] as String?,
      tgUserId: json['tg_user_id'] as String?,
      role: json['role'] as String?,
      imageUrl: json['image_url'] as String?,
      passport: json['passport'] as String?,
      fcmToken: json['fcm_token'] as String?,
      isActive: json['is_active'] as bool?,
      isStaff: json['is_staff'] as bool?,
      email: json['email'] as String?,
      dateJoined: json['date_joined'] == null
          ? null
          : DateTime.parse(json['date_joined'] as String),
      region: (json['region'] as num?)?.toInt(),
      city: (json['city'] as num?)?.toInt(),
      dmtt: (json['dmtt'] as num?)?.toInt(),
      groups: (json['groups'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
      userPermissions: (json['user_permissions'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
      mainDmtt: json['main_dmtt'] == null
          ? null
          : MainDmtt.fromJson(json['main_dmtt'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UserDataResponseDtoToJson(
        UserDataResponseDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'last_login': instance.lastLogin?.toIso8601String(),
      'is_superuser': instance.isSuperuser,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'username': instance.username,
      'phone_number': instance.phoneNumber,
      'password': instance.password,
      'district': instance.district,
      'tg_user_id': instance.tgUserId,
      'role': instance.role,
      'main_dmtt': instance.mainDmtt,
      'image_url': instance.imageUrl,
      'passport': instance.passport,
      'fcm_token': instance.fcmToken,
      'is_active': instance.isActive,
      'is_staff': instance.isStaff,
      'email': instance.email,
      'date_joined': instance.dateJoined?.toIso8601String(),
      'region': instance.region,
      'city': instance.city,
      'dmtt': instance.dmtt,
      'groups': instance.groups,
      'user_permissions': instance.userPermissions,
    };
