// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AttendanceResponseDto _$AttendanceResponseDtoFromJson(
        Map<String, dynamic> json) =>
    AttendanceResponseDto(
      (json['id'] as num).toInt(),
      json['date'] as String?,
      json['dmtt'] == null
          ? null
          : DmttDto.fromJson(json['dmtt'] as Map<String, dynamic>),
      (json['user'] as num?)?.toInt(),
      (json['morning_child_count'] as num?)?.toInt(),
      (json['short_group_child_count'] as num?)?.toInt(),
      (json['employee_count'] as num?)?.toInt(),
    );

Map<String, dynamic> _$AttendanceResponseDtoToJson(
        AttendanceResponseDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'date': instance.date,
      'dmtt': instance.dmtt,
      'user': instance.user,
      'morning_child_count': instance.morningChildCount,
      'short_group_child_count': instance.shortGroupChildCount,
      'employee_count': instance.employeeCount,
    };

DmttDto _$DmttDtoFromJson(Map<String, dynamic> json) => DmttDto(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      region: (json['region'] as num?)?.toInt(),
      district: (json['district'] as num?)?.toInt(),
    );

Map<String, dynamic> _$DmttDtoToJson(DmttDto instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'region': instance.region,
      'district': instance.district,
    };
