// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AttendanceRequestDto _$AttendanceRequestDtoFromJson(
        Map<String, dynamic> json) =>
    AttendanceRequestDto(
      morningChildCount: (json['morning_child_count'] as num).toInt(),
      shortGroupChildCount: (json['short_group_child_count'] as num).toInt(),
      employeeCount: (json['employee_count'] as num).toInt(),
    );

Map<String, dynamic> _$AttendanceRequestDtoToJson(
        AttendanceRequestDto instance) =>
    <String, dynamic>{
      'morning_child_count': instance.morningChildCount,
      'short_group_child_count': instance.shortGroupChildCount,
      'employee_count': instance.employeeCount,
    };
