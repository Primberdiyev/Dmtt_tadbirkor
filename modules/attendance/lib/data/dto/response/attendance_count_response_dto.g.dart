// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_count_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AttendanceCountResponseDto _$AttendanceCountResponseDtoFromJson(
        Map<String, dynamic> json) =>
    AttendanceCountResponseDto(
      id: (json['id'] as num).toInt(),
      morningChildCount: (json['morning_child_count'] as num?)?.toInt(),
      shortGroupChildCount: (json['short_group_child_count'] as num?)?.toInt(),
      employeeCount: (json['employee_count'] as num?)?.toInt(),
    );

Map<String, dynamic> _$AttendanceCountResponseDtoToJson(
        AttendanceCountResponseDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'morning_child_count': instance.morningChildCount,
      'short_group_child_count': instance.shortGroupChildCount,
      'employee_count': instance.employeeCount,
    };
