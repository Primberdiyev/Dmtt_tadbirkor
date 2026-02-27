import 'package:attendance/attendance.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'attendance_response_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class AttendanceResponseDto {
  const AttendanceResponseDto(
    this.id,
    this.date,
    this.dmtt,
    this.user,
    this.morningChildCount,
    this.shortGroupChildCount,
    this.employeeCount,
  );
  factory AttendanceResponseDto.fromJson(Map<String, dynamic> json) =>
      _$AttendanceResponseDtoFromJson(json);

  final int id;
  final String? date;
  final DmttDto? dmtt;
  final int? user;
  final int? morningChildCount;
  final int? shortGroupChildCount;
  final int? employeeCount;
}

@JsonSerializable(fieldRename: FieldRename.snake)
class DmttDto {
  const DmttDto({
    this.id,
    this.name,
    this.region,
    this.district,
  });
  factory DmttDto.fromJson(Map<String, dynamic> json) =>
      _$DmttDtoFromJson(json);

  final int? id;
  final String? name;
  final int? region;
  final int? district;
}

extension AttendanceEx on AttendanceResponseDto {
  AttendanceEntity toEntity() {
    return AttendanceEntity(
      id: id,
      date: Formatter.tryShortDateFormatParse(date ?? ''),
      name: dmtt?.name ?? '',
      region: dmtt?.region ?? 0,
      district: dmtt?.district ?? 0,
      morningChildCount: morningChildCount ?? 0,
      shortGroupChildCount: shortGroupChildCount ?? 0,
      employeeCount: employeeCount ?? 0,
    );
  }
}
