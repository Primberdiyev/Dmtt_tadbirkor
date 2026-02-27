// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_update_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserUpdateRequestDto _$UserUpdateRequestDtoFromJson(
        Map<String, dynamic> json) =>
    UserUpdateRequestDto(
      firstName: json['first_name'] as String?,
      lastName: json['last_name'] as String?,
      phoneNumber: json['phone_number'] as String?,
    );

Map<String, dynamic> _$UserUpdateRequestDtoToJson(
        UserUpdateRequestDto instance) =>
    <String, dynamic>{
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'phone_number': instance.phoneNumber,
    };
